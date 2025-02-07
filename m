From: "roberth" <roberth@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/6] lib.systems: deprecate `==` comparison between elaborated platforms
Date: Fri, 07 Feb 2025 17:41:40 +0000
Message-ID: <380005.rc1946922313@nixpkgs.nixlore.dev>
In-Reply-To: <380005.r2602399020@nixpkgs.nixlore.dev>
References: <380005@nixpkgs.nixlore.dev> <380005.r2602399020@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/380005#discussion_r1946922313
X-GitHub-Login: roberth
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

Most of these could be changed to `buildPlatform.canExecute hostPlatform`, but let's keep the treewide change minimal.
