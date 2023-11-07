From: "rrbutani" <rrbutani@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] llvmPackages_10.llvm: fix build with clang 16
Date: Tue, 07 Nov 2023 06:45:14 +0000
Message-ID: <265967.rc1384450746@nixpkgs.nixlore.dev>
In-Reply-To: <265967.patch.01d3b7449c6c@nixpkgs.nixlore.dev>
References: <265967@nixpkgs.nixlore.dev> <265967.patch.01d3b7449c6c@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/265967#discussion_r1384450746
X-GitHub-Login: rrbutani
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/compilers/llvm/10/llvm/default.nix b/pkgs/development/compilers/llvm/10/llvm/default.nix
> @@ -133,7 +133,17 @@ in stdenv.mkDerivation (rec {
> [...]
>      })
> -  ] ++ lib.optional enablePolly ./gnu-install-dirs-polly.patch;
> +  ] ++ lib.optionals enablePolly [
> +    ./gnu-install-dirs-polly.patch
> +    # Add missing isl header includess required to build LLVM 10 + Polly with clang 16.
> +    (fetchpatch {
> +      name = "polly-ppcg-isl-headers.patch";
> +      url = "https://repo.or.cz/ppcg.git/patch/098ba285306114dc71497f7b51c357f69c9b4472";

nice find!
