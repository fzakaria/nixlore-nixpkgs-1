From: "Nebucatnetzer" <Nebucatnetzer@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] nixos/librenms: Add documentation and an option for syslog
Date: Mon, 02 Jun 2025 16:03:38 +0000
Message-ID: <410533.rc2121593860@nixpkgs.nixlore.dev>
In-Reply-To: <410533.rc2121099880@nixpkgs.nixlore.dev>
References: <410533@nixpkgs.nixlore.dev> <410533.rc2121099880@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/410533#discussion_r2121593860
X-GitHub-Login: Nebucatnetzer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/monitoring/librenms.md b/nixos/modules/services/monitoring/librenms.md
> @@ -0,0 +1,84 @@
> [...]
> +## Ignore certain mount points
> +
> +By default LibreNMS monitors every mount point including virtual devices.
> +This can be hard to get an overview over the actual state of the system.
> +
> +To counter this you can configure LibreNMS to ignore specified mount points.
> +LibreNMS upstream ignores these mount points by default: https://github.com/librenms/librenms/blob/d231d628c537747e73a5decb1f6ee585ceffc647/resources/definitions/config_definitions.json#L4372
> +However these defaults aren't set on NixOS by default so we need to add them manually to the settings attribute set.

> Hmm, on second thought, maybe that's not what we want either. There are certainly many cases where a list or a dictionary should be completely overwritten and not merged.

I personally would be okay with just mentioning this next to the option and in the manual and point people to the upstream definitions.

> "If you touch the settings, make sure what upstream defaults are and include them if needed."
