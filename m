From: "justinkb" <justinkb@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] blender: fix hip support
Date: Sun, 25 May 2025 15:45:46 +0000
Message-ID: <410748.rc2106237880@nixpkgs.nixlore.dev>
In-Reply-To: <410748.rc2106191707@nixpkgs.nixlore.dev>
References: <410748@nixpkgs.nixlore.dev> <410748.rc2106191707@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/410748#discussion_r2106237880
X-GitHub-Login: justinkb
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

Good catch, I might need to change my font settings, I didn't catch that "' thing at all. I'll revise the PR later and force push with your suggestions incorporated. I also have a new hiprt package and accompanying blender enablement patch that I might add in a separate PR
