From: "emilazy" <emilazy@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] lib.systems: introduce toolchain, cc, and bintools attributes
Date: Fri, 24 Jan 2025 00:27:40 +0000
Message-ID: <365057.rc1927920570@nixpkgs.nixlore.dev>
In-Reply-To: <365057.r2571279521@nixpkgs.nixlore.dev>
References: <365057@nixpkgs.nixlore.dev> <365057.r2571279521@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/365057#discussion_r1927920570
X-GitHub-Login: emilazy
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/compilers/rust/1_83.nix b/pkgs/development/compilers/rust/1_83.nix
> @@ -36,13 +36,27 @@ let
> [...]
> +          )
> +          {
> +            # Force LLVM to compile using clang + LLVM libs when targeting pkgsLLVM
> +            stdenv = pkgSet.stdenv.override {
> +              allowedRequisites = null;
> +              cc = pkgSet.pkgsBuildHost.llvmPackages_19.clangUseLLVM;
> +            };
> +          }

I’m extremely sceptical that any of the stuff in this file is necessary/correct, rather than just working around the existing cross problems with the Rust deriavtion (and IIRC it broke stuff when I was trying to make our Rust WASM packaging work properly). We can keep it like this for now, but this is going to break varying these variables independently, and hopefully this can be dropped after @rhelmot’s Rust cross clean‐up PR is done.
