From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] nixos/librenms: Add documentation and an option for syslog
Date: Mon, 17 Nov 2025 14:41:46 +0000
Message-ID: <410533.rc2534351871@nixpkgs.nixlore.dev>
In-Reply-To: <410533.patch.8a2252d91197@nixpkgs.nixlore.dev>
References: <410533@nixpkgs.nixlore.dev> <410533.patch.8a2252d91197@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/410533#discussion_r2534351871
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/monitoring/librenms.md b/nixos/modules/services/monitoring/librenms.md
> @@ -0,0 +1,94 @@
> [...]
> +## Ignore certain mount points
> +
> +By default LibreNMS monitors every mount point including virtual devices.
> +This can be hard to get an overview over the actual state of the system.
> +
> +To counter this you can configure LibreNMS to ignore specified mount points.
> +LibreNMS upstream ignores these mount points by default: [Default Ignored mount points](https://github.com/librenms/librenms/blob/master/resources/definitions/config_definitions.json#L4596-L4602)
> +When we want to extend that list we need to include the defaults as well, otherwise they get overwritten by our new list.

This is bad practise. People should use mkForce to remove those and the default should be repeated in config.

You can use options.services.….default to access the default
