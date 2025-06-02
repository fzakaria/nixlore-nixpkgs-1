From: "NetaliDev" <NetaliDev@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] nixos/librenms: Add documentation and an option for syslog
Date: Mon, 02 Jun 2025 14:14:56 +0000
Message-ID: <410533.rc2121285977@nixpkgs.nixlore.dev>
In-Reply-To: <410533.rc2121099880@nixpkgs.nixlore.dev>
References: <410533@nixpkgs.nixlore.dev> <410533.rc2121099880@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/410533#discussion_r2121285977
X-GitHub-Login: NetaliDev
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

I'm wondering why the defaults are not taken over, because the module is actually built in such a way that it only overwrites explicitly set config keys and uses the upstream defaults for everything else:

https://github.com/NixOS/nixpkgs/blob/314cfdddb5b844a299920613db39a440cff1e4f4/nixos/modules/services/monitoring/librenms.nix#L58

However, I have never used this feature (and only found out that it exists through this). So feel free to add these settings as defaults.
