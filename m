From: "dotlambda" <dotlambda@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python312Packages.rns: fix script shebang to use python-env
Date: Sun, 25 Aug 2024 17:20:37 +0000
Message-ID: <337285.rc1730398774@nixpkgs.nixlore.dev>
In-Reply-To: <337285.patch.d555dbb0a5ff@nixpkgs.nixlore.dev>
References: <337285@nixpkgs.nixlore.dev> <337285.patch.d555dbb0a5ff@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/337285#discussion_r1730398774
X-GitHub-Login: dotlambda
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/rns/default.nix b/pkgs/development/python-modules/rns/default.nix
> @@ -34,6 +35,12 @@ buildPythonPackage rec {
>    # Module has no tests
>    doCheck = false;
>  
> +  postPatch = ''
> +    sed -i '3682s|#!/usr/bin/env python3|#!${

~Use `substituteInPlace`.~
@emilazy's solution is better
