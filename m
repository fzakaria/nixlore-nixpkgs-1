From: "thefossguy" <thefossguy@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] Add nixos-needsreboot to NixOS
Date: Mon, 22 Apr 2024 02:19:59 +0000
Message-ID: <303764.rc1574045699@nixpkgs.nixlore.dev>
In-Reply-To: <303764.rc1568180895@nixpkgs.nixlore.dev>
References: <303764@nixpkgs.nixlore.dev> <303764.rc1568180895@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/303764#discussion_r1574045699
X-GitHub-Login: thefossguy
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/misc/nixos-needsreboot.nix b/nixos/modules/services/misc/nixos-needsreboot.nix
> @@ -0,0 +1,24 @@
> [...]
> +      enable = lib.mkEnableOption "nixos-needsreboot, which determines if you need to reboot your NixOS machine";
> +    };
> +  };
> +
> +  config = lib.mkIf cfg.enable {
> +    systemd.services.nixos-needsreboot = {
> +      description = "Determine if you need to reboot your NixOS machine";
> +      requires = [ "nixos-upgrade.service" ];

Oh, assertion. I was sleepy and misread+mistook it for depending on `config.system.autoUpgrade.enable`. Sorry, my bad lol
