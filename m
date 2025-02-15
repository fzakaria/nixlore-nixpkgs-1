From: "ambroisie" <ambroisie@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] nixos/caddy: validate config on build by default
Date: Sat, 15 Feb 2025 18:42:01 +0000
Message-ID: <380894.rc1957172518@nixpkgs.nixlore.dev>
In-Reply-To: <380894.rc1957115013@nixpkgs.nixlore.dev>
References: <380894@nixpkgs.nixlore.dev> <380894.rc1957115013@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/380894#discussion_r1957172518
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

> PS: the native inputs use cfg.package not pkgs.buildPackages.caddy - so if you build for arm on x86 it would fail ...

That's what I'm getting at: I thought splicing would take care of "switching" to `buildPackages` automatically for `nativeBuildInputs`.
