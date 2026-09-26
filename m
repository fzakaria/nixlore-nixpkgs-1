From: "siraben" <siraben@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/11] mlibc: init at 7.0.0
Date: Sat, 26 Sep 2026 18:56:45 +0000
Message-ID: <371092.rc4112405817@nixpkgs.nixlore.dev>
In-Reply-To: <371092.r5327004996@nixpkgs.nixlore.dev>
References: <371092@nixpkgs.nixlore.dev> <371092.r5327004996@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/371092#discussion_r4112405817
X-GitHub-Login: siraben
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/compilers/llvm/common/clang/default.nix b/pkgs/development/compilers/llvm/common/clang/default.nix
> @@ -54,6 +54,9 @@ stdenv.mkDerivation (
>        # Remove extraneous ".a" suffix from baremetal clang_rt.builtins when compiling for baremetal.
>        # https://reviews.llvm.org/D51899
>        (getVersionFile "clang/gnu-install-dirs.patch")
> +      # Define __mlibc__ for *-mlibc* targets, so software can detect mlibc.
> +      # This mirrors what the GCC patches do for mlibc targets.
> +      ./mlibc-target.patch

The unconditional patch changes every Clang derivation and 80k dependents, should be in follow up PR probably
