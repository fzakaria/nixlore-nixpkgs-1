From: "sheepforce" <sheepforce@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] libint: 2.8.2 -> 2.9.0
Date: Tue, 02 Apr 2024 09:32:30 +0000
Message-ID: <300903.rc1547495439@nixpkgs.nixlore.dev>
In-Reply-To: <300903.rc1547489131@nixpkgs.nixlore.dev>
References: <300903@nixpkgs.nixlore.dev> <300903.rc1547489131@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/300903#discussion_r1547495439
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

I mean if `/bin/rm` is not matched then there is not really a problem. Either there is `rm`, which is fine, or there is no rm at all, which is also fine :)
