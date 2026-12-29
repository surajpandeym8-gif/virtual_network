resource "azurerm_virtual_network" "vnet" {
for_each = var.virtual_networks
name = "${var.environment}-${each.value.name}"
resource_group_name =  data.azurerm_resource_group.rg[each.key].name
location = data.azurerm_resource_group.rg[each.key].location
address_space = each.value.address_space
}

