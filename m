From: "jian-lin" <jian-lin@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] Add nixos-needsreboot to NixOS
Date: Thu, 02 May 2024 02:50:38 +0000
Message-ID: <303764.rc1587004032@nixpkgs.nixlore.dev>
In-Reply-To: <303764.rc1584674943@nixpkgs.nixlore.dev>
References: <303764@nixpkgs.nixlore.dev> <303764.rc1584674943@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/303764#discussion_r1587004032
X-GitHub-Login: jian-lin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/misc/nixos-needsreboot.nix b/nixos/modules/services/misc/nixos-needsreboot.nix
> @@ -0,0 +1,29 @@
> [...]
> +      message  = "Please enable 'system.autoUpgrade'.";
> +    }];
> +
> +    systemd.services.nixos-needsreboot = {
> +      description = "Determine if you need to reboot your NixOS machine";
> +      requires = [ "nixos-upgrade.service" ];
> +      wantedBy = [ "multi-user.target" ];
> +      serviceConfig = {

https://wiki.nixos.org/wiki/Systemd/Hardening

An example: https://github.com/NixOS/nixpkgs/blob/c1a16412b44d133c7f6a37ad993bfd7323bd9180/nixos/modules/services/hardware/kanata.nix#L117-L148
