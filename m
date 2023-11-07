From: "dbaynard" <dbaynard@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/caddy: optional formatting of Caddyfile
Date: Tue, 07 Nov 2023 21:15:09 +0000
Message-ID: <266145.rc1385594506@nixpkgs.nixlore.dev>
In-Reply-To: <266145.patch.d3bfa162ca93@nixpkgs.nixlore.dev>
References: <266145@nixpkgs.nixlore.dev> <266145.patch.d3bfa162ca93@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/266145#discussion_r1385594506
X-GitHub-Login: dbaynard
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/web-servers/caddy/default.nix b/nixos/modules/services/web-servers/caddy/default.nix
> @@ -45,7 +45,8 @@ let
>            caddy fmt --overwrite $out/Caddyfile
>          '';
>        in
> -      "${if pkgs.stdenv.buildPlatform == pkgs.stdenv.hostPlatform then Caddyfile-formatted else Caddyfile}/Caddyfile";
> +      "${if cfg.formatCaddyfile && pkgs.stdenv.buildPlatform == pkgs.stdenv.hostPlatform
> +         then Caddyfile-formatted else Caddyfile}/Caddyfile";

I'm not 💯 on the style guide for `if` expressions.
