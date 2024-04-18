From: "numinit" <numinit@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] klee: make llvmPackages and uclibc overridable
Date: Thu, 18 Apr 2024 19:17:20 +0000
Message-ID: <304204.rc1571250886@nixpkgs.nixlore.dev>
In-Reply-To: <304204.rc1569958324@nixpkgs.nixlore.dev>
References: <304204@nixpkgs.nixlore.dev> <304204.rc1569958324@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/304204#discussion_r1571250886
X-GitHub-Login: numinit
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/science/logic/klee/default.nix b/pkgs/applications/science/logic/klee/default.nix
> @@ -104,7 +100,9 @@ in stdenv.mkDerivation rec {
>  
>    passthru = {
>      # Let the user depend on `klee.uclibc` for klee-uclibc
> -    uclibc = kleeuClibc;
> +    uclibc = callPackage ./klee-uclibc.nix {
> +      inherit llvmPackages extraKleeuClibcConfig debugRuntime runtimeAsserts;
> +    };

I think I like that better since apparently overrideAttrs on passthru doesn't work how I thought.
