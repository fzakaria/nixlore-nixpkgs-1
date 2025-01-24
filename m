From: "emilazy" <emilazy@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] lib.systems: introduce toolchain, cc, and bintools attributes
Date: Fri, 24 Jan 2025 02:10:21 +0000
Message-ID: <365057.rc1927989994@nixpkgs.nixlore.dev>
In-Reply-To: <365057.r2571279521@nixpkgs.nixlore.dev>
References: <365057@nixpkgs.nixlore.dev> <365057.r2571279521@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/365057#discussion_r1927989994
X-GitHub-Login: emilazy
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
> @@ -61,15 +61,15 @@ with pkgs;
>        # thing to to create an earlier thing (leading to infinite recursion) and
>        # we also would still respect the stage arguments choices for these
>        # things.
> -      (if stdenvNoCC.hostPlatform.isDarwin || stdenvNoCC.hostPlatform.useLLVM or false
> +      (if stdenvNoCC.hostPlatform.cc == "clang"
>         then overrideCC stdenvNoCC buildPackages.llvmPackages.clangNoCompilerRt
>         else gccCrossLibcStdenv)

This seems a bit entangled with `compiler-rt`? Might need an assert in here for them matching.
