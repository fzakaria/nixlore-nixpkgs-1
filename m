From: "kirillrdy" <kirillrdy@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] libint: 2.8.2 -> 2.9.0
Date: Tue, 02 Apr 2024 09:35:50 +0000
Message-ID: <300903.rc1547500191@nixpkgs.nixlore.dev>
In-Reply-To: <300903.rc1547489131@nixpkgs.nixlore.dev>
References: <300903@nixpkgs.nixlore.dev> <300903.rc1547489131@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/300903#discussion_r1547500191
X-GitHub-Login: kirillrdy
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

if there is no `/bin/rm` maybe it should fail and file path  needs to be remove from `for` loop ?
