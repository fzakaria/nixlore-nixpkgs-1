From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] gnulib: Fix path to perl in prefix-gnulib-mk
Date: Sun, 02 Jun 2024 20:14:14 +0000
Message-ID: <274161.rc1623645719@nixpkgs.nixlore.dev>
In-Reply-To: <274161.patch.056d2189fff7@nixpkgs.nixlore.dev>
References: <274161@nixpkgs.nixlore.dev> <274161.patch.056d2189fff7@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/274161#discussion_r1623645719
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/tools/gnulib/default.nix b/pkgs/development/tools/gnulib/default.nix
> @@ -12,6 +12,17 @@ stdenv.mkDerivation rec {
> [...]
> +    substituteInPlace build-aux/useless-if-before-free \
> +      --replace '#!/bin/sh' '#!${perl}/bin/perl'
> +    substituteInPlace build-aux/update-copyright \
> +      --replace '#!/bin/sh' '#!${perl}/bin/perl'
> +    substituteInPlace build-aux/gitlog-to-changelog \
> +      --replace '#!/bin/sh' '#!${perl}/bin/perl'
> +    substituteInPlace build-aux/announce-gen \
> +      --replace '#!/bin/sh' '#!${perl}/bin/perl'

```suggestion
    for f in build-aux/{announce-gen,gitlog-to-changelog,prefix-gnulib-mk,useless-if-before-free,update-copyright}; do
      substituteInPlace $f \
        --replace-fail '#!/bin/sh' '#!${perl}/bin/perl'
     done
```
