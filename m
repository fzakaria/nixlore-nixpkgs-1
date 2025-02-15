From: "ambroisie" <ambroisie@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] nixos/caddy: validate config on build by default
Date: Sat, 15 Feb 2025 13:08:10 +0000
Message-ID: <380894.rc1957115013@nixpkgs.nixlore.dev>
In-Reply-To: <380894.patch.ad8ff68950e7@nixpkgs.nixlore.dev>
References: <380894@nixpkgs.nixlore.dev> <380894.patch.ad8ff68950e7@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/380894#discussion_r1957115013
X-GitHub-Login: ambroisie
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/web-servers/caddy/default.nix b/nixos/modules/services/web-servers/caddy/default.nix
> @@ -53,17 +53,20 @@ let
>            ${concatMapStringsSep "\n" mkVHostConf virtualHosts}
>          '';
>  
> +        nativeCaddy = lib.getExe pkgs.buildPackages.caddy;

Is `nativeCaddy` necessary, given that `caddy` is part of `nativeBuildInputs`? I'd expect splicing to work correctly here.
