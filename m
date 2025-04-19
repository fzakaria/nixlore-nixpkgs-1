From: "GrimmTheShrimp" <GrimmTheShrimp@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] autoPatchPkgConfigHook: init
Date: Sat, 19 Apr 2025 15:00:46 +0000
Message-ID: <394610.rc2051499431@nixpkgs.nixlore.dev>
In-Reply-To: <394610.rc2049560863@nixpkgs.nixlore.dev>
References: <394610@nixpkgs.nixlore.dev> <394610.rc2049560863@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/394610#discussion_r2051499431
X-GitHub-Login: GrimmTheShrimp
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

Alright then, disregard - i thought i read something like that, sorry
