From: "markuskowa" <markuskowa@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] pmix: split outputs to out and dev
Date: Tue, 23 Jan 2024 15:40:55 +0000
Message-ID: <282034.rc1463487395@nixpkgs.nixlore.dev>
In-Reply-To: <282034.rc1463326775@nixpkgs.nixlore.dev>
References: <282034@nixpkgs.nixlore.dev> <282034.rc1463326775@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/282034#discussion_r1463487395
X-GitHub-Login: markuskowa
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/libraries/pmix/default.nix b/pkgs/development/libraries/pmix/default.nix
> @@ -46,6 +52,26 @@ stdenv.mkDerivation rec {
> [...]
> +  '';
> +
> +  postFixup = ''
> +    # The build info (parameters to ./configure) are hardcoded
> +    # into the library. This clears all references to $dev/include.
> +    remove-references-to -t $dev $(readlink -f $out/lib/libpmix.so)
> +
> +    # Fix compiler to the one pmix was built with

This is the same logic as in openmpi, which was introduced here: https://github.com/NixOS/nixpkgs/pull/58964#discussion_r275059427.
The original just says "gcc", which would work in most cases. However, fixing the compiler at build time guarantees that your whatever build with the wrapper is build with the same compiler version as pmix (unless you chose to deliberately override the compiler).
The fact that you use `targetPackages` instead of just `stdenv.cc` is supposed to make it cross compiler proof. Although I have never tried to cross build any of the packages of the MPI ecosystem.
