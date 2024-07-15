From: "JarvisCraft" <JarvisCraft@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] openvpn3: v20 -> v23
Date: Mon, 15 Jul 2024 09:47:15 +0000
Message-ID: <326623.rc1677570468@nixpkgs.nixlore.dev>
In-Reply-To: <326623.rc1676325712@nixpkgs.nixlore.dev>
References: <326623@nixpkgs.nixlore.dev> <326623.rc1676325712@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/326623#discussion_r1677570468
X-GitHub-Login: JarvisCraft
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/programs/openvpn3.nix b/nixos/modules/programs/openvpn3.nix
> @@ -1,43 +1,42 @@
> [...]
> -      cfg.package
> -    ];
> -  };
> +    environment.systemPackages = [ cfg.package ];
> +
> +    systemd.packages = [ cfg.package ];
>  
> +    system.activationScripts.openvpn3-admin-init-config = ''

Fair enough)

It desugars into the following systemd `system/` service:

```systemd
[Unit]
After=systemd-resolved.service
Before=openvpn3-session@.service
Description=Generates openvpn3 configuration files

[Service]
# ... A few auto-generated Environment definitions ...
ExecStart=/nix/store/.../bin/openvpn3-admin init-config --write-configs --force
RemainAfterExit=yes
Type=oneshot

[Install]
WantedBy=openvpn3-session@.service
```
