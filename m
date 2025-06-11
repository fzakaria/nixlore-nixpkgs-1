From: "MattSturgeon" <MattSturgeon@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] doc: fix build in CI
Date: Wed, 11 Jun 2025 07:49:22 +0000
Message-ID: <415719.rc2139452345@nixpkgs.nixlore.dev>
In-Reply-To: <415719.rc2138930929@nixpkgs.nixlore.dev>
References: <415719@nixpkgs.nixlore.dev> <415719.rc2138930929@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/415719#discussion_r2139452345
X-GitHub-Login: MattSturgeon
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/doc/doc-support/package.nix b/doc/doc-support/package.nix
> @@ -57,10 +57,8 @@ stdenvNoCC.mkDerivation (
>        substituteInPlace ./languages-frameworks/python.section.md \
>          --subst-var-by python-interpreter-table "$(<"${pythonInterpreterTable}")"
> 
> -      cat \
> -        ./functions/library.md.in \
> -        ${lib-docs}/index.md \
> -        > ./functions/library.md
> +      cat ./functions/library.md.in ${lib-docs}/index.md > ./functions/library.md

Is the CI passing because we now build the docs using the pinned nixpkgs instead of the current PR's merge commit? I.e. since https://github.com/NixOS/nixpkgs/pull/412102

We may need to test this with nixpkgs-review and/or local builds instead.
