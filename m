From: "kirillrdy" <kirillrdy@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] pkgs/README.md: clarify guidelines for `meta.mainProgram`
Date: Wed, 17 Jan 2024 11:29:15 +0000
Message-ID: <281490.rc1455314490@nixpkgs.nixlore.dev>
In-Reply-To: <281490.rc1455207666@nixpkgs.nixlore.dev>
References: <281490@nixpkgs.nixlore.dev> <281490.rc1455207666@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/281490#discussion_r1455314490
X-GitHub-Login: kirillrdy
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/README.md b/pkgs/README.md
> @@ -384,7 +384,7 @@ All versions of a package _must_ be included in `all-packages.nix` to make sure
>  * `meta.license` must be set and match the upstream license.
>    * If there is no upstream license, `meta.license` should default to `lib.licenses.unfree`.
>    * If in doubt, try to contact the upstream developers for clarification.
> -* `meta.mainProgram` must be set when appropriate.
> +* `meta.mainProgram` must be set when there is any main binary for the package in `$out/bin`. Do not set this to `pname`; use a hardcoded string.

did my reply in linked issue made `coreutils` invalid counterexample ?

coreutils has bin/coreutils, maybe it's good to have mainProgram to point to it. One other package I thought of is imagemagick, and it has `bin/magic` thats essentially same as `bin/coreutils` ( it's a proxy to execute other tools )

can people think of other examples ?
