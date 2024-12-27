From: "OPNA2608" <OPNA2608@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] wlcs,mir_2_15: Fix GCC 14 compat
Date: Fri, 27 Dec 2024 12:31:36 +0000
Message-ID: <368425.rc1898485781@nixpkgs.nixlore.dev>
In-Reply-To: <368425.rc1898177237@nixpkgs.nixlore.dev>
References: <368425@nixpkgs.nixlore.dev> <368425.rc1898177237@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/368425#discussion_r1898485781
X-GitHub-Login: OPNA2608
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/wl/wlcs/package.nix b/pkgs/by-name/wl/wlcs/package.nix
> @@ -38,6 +48,9 @@ stdenv.mkDerivation (finalAttrs: {
>      wayland-scanner # needed by cmake
>    ];
>  
> +  # Whatever default optimisation level is in use here (can reproduce with -O3) breaks std::function usage in some tests
> +  env.NIX_CFLAGS_COMPILE = "-O2";

*Might* be this upstream issue? The explained situation there seems to be around LTO, but the error points at the same line…

https://github.com/canonical/wlcs/issues/346

Considering that the "fix" there was to just disable LTO in the Debian build code, and there are references to this being a compiler/linker issue, let's go with disabling the warning for now until upstream (whichever one that may be here) sorts that out.
