From: "markuskowa" <markuskowa@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] libint: 2.8.2 -> 2.9.0
Date: Tue, 02 Apr 2024 10:29:53 +0000
Message-ID: <300903.rc1547583803@nixpkgs.nixlore.dev>
In-Reply-To: <300903.rc1547489131@nixpkgs.nixlore.dev>
References: <300903@nixpkgs.nixlore.dev> <300903.rc1547489131@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/300903#discussion_r1547583803
X-GitHub-Login: markuskowa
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

As far as I remember, the purpose (and default behavior) of `substituteInPlace` is to fail if the pattern is not found. For that reason it it preferred over, for example  `sed`, so that the code can be removed when it it is not needed anymore.
