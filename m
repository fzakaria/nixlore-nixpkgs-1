From: "witchof0x20" <witchof0x20@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] xivlauncher: init module, add gamemode support
Date: Mon, 07 Apr 2025 20:51:07 +0000
Message-ID: <396815.rc2031990988@nixpkgs.nixlore.dev>
In-Reply-To: <396815.rc2031334410@nixpkgs.nixlore.dev>
References: <396815@nixpkgs.nixlore.dev> <396815.rc2031334410@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/396815#discussion_r2031990988
X-GitHub-Login: witchof0x20
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/programs/xivlauncher.nix b/nixos/modules/programs/xivlauncher.nix
> @@ -0,0 +1,28 @@
> [...]
> +    };
> +  };
> +
> +  config = lib.mkIf cfg.enable {
> +    environment.systemPackages = [ (pkgs.xivlauncher.override { useGameMode = cfg.enableGameMode; }) ];
> +  };
> +
> +  meta.maintainers = with lib.maintainers; [ drakon64 ];

Hm, I prefer to manage xivlauncher at the override/home-manager level personally, but it might be good to get pings about changes if a module is going to exist.
