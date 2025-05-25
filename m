From: "amarshall" <amarshall@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] blender: fix hip support
Date: Sun, 25 May 2025 14:14:36 +0000
Message-ID: <410748.rc2106214904@nixpkgs.nixlore.dev>
In-Reply-To: <410748.rc2106191707@nixpkgs.nixlore.dev>
References: <410748@nixpkgs.nixlore.dev> <410748.rc2106191707@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/410748#discussion_r2106214904
X-GitHub-Login: amarshall
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/bl/blender/package.nix b/pkgs/by-name/bl/blender/package.nix
> @@ -134,7 +134,7 @@ stdenv'.mkDerivation (finalAttrs: {
>                    '${lib.getLib brotli}/lib/libbrotlidec.dylib'
>      '')
>      + (lib.optionalString hipSupport ''
> -      substituteInPlace extern/hipew/src/hipew.c --replace '"/opt/rocm/hip/lib/libamdhip64.so"' '"${rocmPackages.clr}/lib/libamdhip64.so"'
> +      substituteInPlace extern/hipew/src/hipew.c --replace '"/opt/rocm/hip/lib/libamdhip64.so.6"' '"${rocmPackages.clr}/lib/libamdhip64.so"'
>        substituteInPlace extern/hipew/src/hipew.c --replace '"opt/rocm/hip/bin"' '"${rocmPackages.clr}/bin"'

> replace-fail wouldn't have caught this issue…

It would have because the string to substitute matches the ending `"`, so `.so.6"` would not have matched. Changing just `--replace` → `--replace-fail` on nixos-unstable causes the build to fail here.

>  but wanted to keep the PR as minimal as possible

Some minor related cleanup is fine. I think in this case it’s not unreasonable to have in the same commit, but a separate commit in the same PR is also fine.

> Not sure of the usefulness of making that soversion dynamic, there is no predicting what blender devs will do

Sure, but I suspect the most likely thing will be `.so.6` → `.so.7` given the current code. Further, it helps somewhat ensure that we are using a matching ROCm, as if our ROCm changes to v7 but Blender still only references v6, we might have an issue that needs addressing.
