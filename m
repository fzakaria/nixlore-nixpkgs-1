From: "sheepforce" <sheepforce@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] libint: 2.8.2 -> 2.9.0
Date: Tue, 02 Apr 2024 11:54:53 +0000
Message-ID: <300903.rc1547726749@nixpkgs.nixlore.dev>
In-Reply-To: <300903.rc1547489131@nixpkgs.nixlore.dev>
References: <300903@nixpkgs.nixlore.dev> <300903.rc1547489131@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/300903#discussion_r1547726749
X-GitHub-Login: sheepforce
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/libraries/libint/default.nix b/pkgs/development/libraries/libint/default.nix
> @@ -139,7 +139,7 @@ let
>          tests/eri/Makefile \
>          tests/hartree-fock/Makefile \
>          tests/unit/Makefile; do
> -          substituteInPlace $f --replace "/bin/rm" "rm"
> +          substituteInPlace $f --replace-warn "/bin/rm" "rm"

Yes but substituteInPlace is applied to multiple files here and matches multiple of them: https://github.com/search?q=repo%3Aevaleev%2Flibint%20%2Fbin%2Frm&type=code

A warning is fine for me, it will still be logged if some file misses the match and otherwise this is just a harmless normalisation. The introduction of `replace-warn` would be wild if it would be intended not to be used.
