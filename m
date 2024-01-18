From: "viraptor" <viraptor@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] kanata: add support for darwin platforms
Date: Thu, 18 Jan 2024 23:04:40 +0000
Message-ID: <281437.rc1458066475@nixpkgs.nixlore.dev>
In-Reply-To: <281437.rc1458057409@nixpkgs.nixlore.dev>
References: <281437@nixpkgs.nixlore.dev> <281437.rc1458057409@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/281437#discussion_r1458066475
X-GitHub-Login: viraptor
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/system/kanata/default.nix b/pkgs/tools/system/kanata/default.nix
> @@ -1,6 +1,8 @@
> -{ lib
> +{ stdenv
> +, lib
>  , rustPlatform
>  , fetchFromGitHub
> +, IOKit

Instead of inheriting `IOKit` itself in all-packages, add darwin to arguments like in https://github.com/NixOS/nixpkgs/blob/4e1582c0136f371f68c23074acf8ae22ddb14a0a/pkgs/by-name/cm/cmake/package.nix#L30 and either add the whole `darwin.apple_sdk.frameworks.IOKit` to dependencies, or `let` assign the name like in https://github.com/NixOS/nixpkgs/blob/4e1582c0136f371f68c23074acf8ae22ddb14a0a/pkgs/by-name/cm/cmake/package.nix#L34-L35

This allows the main package to be used without the extra IOKit option, so we'll be able to move it to the `by-name` area.
