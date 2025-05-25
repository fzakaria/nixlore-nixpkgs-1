From: "justinkb" <justinkb@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] blender: fix hip support
Date: Sun, 25 May 2025 13:48:20 +0000
Message-ID: <410748.rc2106207863@nixpkgs.nixlore.dev>
In-Reply-To: <410748.rc2106191707@nixpkgs.nixlore.dev>
References: <410748@nixpkgs.nixlore.dev> <410748.rc2106191707@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/410748#discussion_r2106207863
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

I did make those replace-fail changes locally, but wanted to keep the PR as minimal as possible (doh!). Interestingly enough, replace-fail wouldn't have caught this issue, since upstream changed the /opt/rocm/hip/lib/libamdhip64.so to /opt/rocm/hip/lib/libamdhip64.so.6, so it would still have replaced /opt/rocm/hip/lib/libamdhip64.so with our expression and then it would have had .6 after it and we don't produce libamdhip64.so.6 with our derivation. Not sure of the usefulness of making that soversion dynamic, there is no predicting what blender devs will do with this detection code in the future. I mean, this PR is necessary in the first place because they made a weird change to it (4.4 changelog says they dropped rocm <6 support, but they added backwards compat code anyway?)
