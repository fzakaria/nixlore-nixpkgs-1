From: "niklaskorz" <niklaskorz@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] duplicati: 2.1.0.2 -> 2.1.0.5
Date: Mon, 30 Jun 2025 08:40:56 +0000
Message-ID: <412906.rc2174542580@nixpkgs.nixlore.dev>
In-Reply-To: <412906.patch.0fc73e51010d@nixpkgs.nixlore.dev>
References: <412906@nixpkgs.nixlore.dev> <412906.patch.0fc73e51010d@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/412906#discussion_r2174542580
X-GitHub-Login: niklaskorz
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/backup/duplicati.nix b/nixos/modules/services/backup/duplicati.nix
> @@ -53,37 +53,81 @@ in
> [...]
> +      };
>      };
>    };
> 
> -  config = lib.mkIf cfg.enable {
> -    environment.systemPackages = [ cfg.package ];
> +  config =
> +    let

Can you move these into the `let`-block at the top of the module to reduce the module diff? Then this should be good to go, pinky promise
