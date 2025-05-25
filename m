From: "amarshall" <amarshall@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] blender: fix hip support
Date: Sun, 25 May 2025 12:49:10 +0000
Message-ID: <410748.rc2106191707@nixpkgs.nixlore.dev>
In-Reply-To: <410748.patch.1e4112d0b36d@nixpkgs.nixlore.dev>
References: <410748@nixpkgs.nixlore.dev> <410748.patch.1e4112d0b36d@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/410748#discussion_r2106191707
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

`--replace` is deprecated, so change these both to `--replace-fail`, which will also make the problem a build time instead of runtime failure. While we’re at it, make it dynamic so we are less likely to need to manually change it later.

```suggestion
      substituteInPlace extern/hipew/src/hipew.c --replace-fail '"/opt/rocm/hip/lib/libamdhip64.so.${lib.versions.major rocmPackages.clr.version}"' '"${rocmPackages.clr}/lib/libamdhip64.so"'
      substituteInPlace extern/hipew/src/hipew.c --replace-fail '"opt/rocm/hip/bin"' '"${rocmPackages.clr}/bin"'
```
