From: "Nebucatnetzer" <Nebucatnetzer@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] nixos/librenms: Add documentation and an option for syslog
Date: Mon, 02 Jun 2025 14:52:03 +0000
Message-ID: <410533.rc2121399069@nixpkgs.nixlore.dev>
In-Reply-To: <410533.rc2121099880@nixpkgs.nixlore.dev>
References: <410533@nixpkgs.nixlore.dev> <410533.rc2121099880@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/410533#discussion_r2121399069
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

I think I found the problem.
It's not that the defaults aren't getting applied but that they are getting overwritten.
Maybe array_merge doesn't merge the lists inside the array?

Defaults

![image](https://github.com/user-attachments/assets/584bcc0f-3bb7-4e69-bb2c-1b80c80fd89e)

Custom settings

![image](https://github.com/user-attachments/assets/5d402374-284d-419e-8d96-ad81532e4bf5)
