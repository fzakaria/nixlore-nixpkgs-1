From: "alyssais" <alyssais@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] autoPatchPkgConfigHook: init
Date: Thu, 24 Apr 2025 11:35:46 +0000
Message-ID: <394610.rc2058177557@nixpkgs.nixlore.dev>
In-Reply-To: <394610.rc2049560863@nixpkgs.nixlore.dev>
References: <394610@nixpkgs.nixlore.dev> <394610.rc2049560863@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/394610#discussion_r2058177557
X-GitHub-Login: alyssais
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
> @@ -1004,6 +1004,36 @@ with pkgs;
> [...]
> +      }
> +      (
> +        writeScript "patch-pc.sh" ''
> +          fixupOutputHooks+=(autoPatchPcHook)
> +
> +          autoPatchPcHook() (
> +              # Some packages list their own libraries as deps, they should be searched first in case of cyclic deps
> +              export PKG_CONFIG_PATH_${pkgconf.suffixSalt}="$prefix/lib/pkgconfig:$prefix/share/pkgconfig:$PKG_CONFIG_PATH"

It's the package variable override environment variables that don't work with pkgconf.
