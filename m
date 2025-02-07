From: "wolfgangwalther" <wolfgangwalther@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/6] lib.systems: deprecate `==` comparison between elaborated platforms
Date: Fri, 07 Feb 2025 20:22:51 +0000
Message-ID: <380005.rc1947139250@nixpkgs.nixlore.dev>
In-Reply-To: <380005.rc1946922313@nixpkgs.nixlore.dev>
References: <380005@nixpkgs.nixlore.dev> <380005.rc1946922313@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/380005#discussion_r1947139250
X-GitHub-Login: wolfgangwalther
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/config/fonts/fontconfig.nix b/nixos/modules/config/fonts/fontconfig.nix
> @@ -58,7 +58,7 @@ let
>        <fontconfig>
> 
>          ${lib.concatStringsSep "\n" (map (font: "<dir>${font}</dir>") config.fonts.packages)}
> -        ${lib.optionalString (pkgs.stdenv.hostPlatform == pkgs.stdenv.buildPlatform) ''
> +        ${lib.optionalString (pkgs.stdenv.hostPlatform.equals pkgs.stdenv.buildPlatform) ''

There are also a few cases of `assert crossSystem == localSystem;`, but I assume they are still handled by:

https://github.com/NixOS/nixpkgs/blob/354b12de95fe2884c6ca82a48a253c127aa5d9ac/pkgs/top-level/default.nix#L96-L100
