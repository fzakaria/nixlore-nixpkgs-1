From: "felbinger" <felbinger@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Documentation: services.netbox.plugins
Date: Mon, 25 May 2026 10:11:42 +0000
Message-ID: <261522.c4533422144@nixpkgs.nixlore.dev>
In-Reply-To: <261522@nixpkgs.nixlore.dev>
References: <261522@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/261522#issuecomment-4533422144
X-GitHub-Login: felbinger
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> I've added a note about this to the [Wiki](https://wiki.nixos.org/wiki/NetBox#Plugins). On an unrelated note, could we somehow embed the plugin identifier as an attribute for `settings.PLUGINS` inside the derivations for plugins? Maybe as an extra attribute that's passed through. The module could then automatically add the plugin identifier, based on `services.netbox.plugins`, to the settings for a better UX.

There are several plugins, that are incompatible with each other (e.g. routing + bgp, security + data flows). What do you think about adding options to the netbox module to add plugins in a declarative manner? This way we could add certain assertions to ensure the combination of plugins does actually work. Also I think it will be easier for new users to understand how to use plugins.

example of incompability between security and data flows plugins
netbox_data_flows.Application.owner: (fields.E304) Reverse accessor 'Owner.application_set' for 'netbox_data_flows.Application.owner' clashes with reverse accessor for 'netbox_security.Application.owner'.
	HINT: Add or change a related_name argument to the definition for 'netbox_data_flows.Application.owner' or 'netbox_security.Application.owner'.
netbox_data_flows.Application.tags: (fields.E304) Reverse accessor 'Tag.application_set' for 'netbox_data_flows.Application.tags' clashes with reverse accessor for 'netbox_security.Application.tags'.
	HINT: Add or change a related_name argument to the definition for 'netbox_data_flows.Application.tags' or 'netbox_security.Application.tags'.
netbox_security.Application.owner: (fields.E304) Reverse accessor 'Owner.application_set' for 'netbox_security.Application.owner' clashes with reverse accessor for 'netbox_data_flows.Application.owner'.
	HINT: Add or change a related_name argument to the definition for 'netbox_security.Application.owner' or 'netbox_data_flows.Application.owner'.
netbox_security.Application.tags: (fields.E304) Reverse accessor 'Tag.application_set' for 'netbox_security.Application.tags' clashes with reverse accessor for 'netbox_data_flows.Application.tags'.
	HINT: Add or change a related_name argument to the definition for 'netbox_security.Application.tags' or 'netbox_data_flows.Application.tags'.
