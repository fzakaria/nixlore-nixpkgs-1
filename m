From: "thefossguy" <thefossguy@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] Add nixos-needsreboot to NixOS
Date: Thu, 02 May 2024 03:44:28 +0000
Message-ID: <303764.rc1587028080@nixpkgs.nixlore.dev>
In-Reply-To: <303764.rc1584674943@nixpkgs.nixlore.dev>
References: <303764@nixpkgs.nixlore.dev> <303764.rc1584674943@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/303764#discussion_r1587028080
X-GitHub-Login: thefossguy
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

I don't think so. It only compares a few filesystem paths and determines version from it. The only write operation it performs is to write what critical "package" was upgraded that necessitates a reboot in the `/var/run/reboot-required` file.
