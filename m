From: "RossComputerGuy" <RossComputerGuy@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] klee: make llvmPackages and uclibc overridable
Date: Thu, 18 Apr 2024 04:39:15 +0000
Message-ID: <304204.rc1569957654@nixpkgs.nixlore.dev>
In-Reply-To: <304204.patch.bc9fffbb3b62@nixpkgs.nixlore.dev>
References: <304204@nixpkgs.nixlore.dev> <304204.patch.bc9fffbb3b62@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/304204#discussion_r1569957654
X-GitHub-Login: RossComputerGuy
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/science/logic/klee/default.nix b/pkgs/applications/science/logic/klee/default.nix
> @@ -37,12 +35,8 @@
> [...]
> -
> -  # The klee-uclibc derivation.
> -  kleeuClibc = callPackage ./klee-uclibc.nix {
> -    inherit stdenv clang llvm extraKleeuClibcConfig debugRuntime runtimeAsserts;
> -  };
> -in stdenv.mkDerivation rec {
> +in
> +llvmPackages.stdenv.mkDerivation (final: rec {

Why `final: rec {` instead of just `rec`?
