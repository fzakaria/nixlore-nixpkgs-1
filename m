From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] gnulib: Fix path to perl in prefix-gnulib-mk
Date: Sat, 30 Dec 2023 01:27:27 +0000
Message-ID: <274161.rc1438454190@nixpkgs.nixlore.dev>
In-Reply-To: <274161.patch.056d2189fff7@nixpkgs.nixlore.dev>
References: <274161@nixpkgs.nixlore.dev> <274161.patch.056d2189fff7@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/274161#discussion_r1438454190
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/tools/gnulib/default.nix b/pkgs/development/tools/gnulib/default.nix
> @@ -12,6 +12,8 @@ stdenv.mkDerivation rec {
>  
>    postPatch = ''
>      patchShebangs gnulib-tool.py
> +    substituteInPlace build-aux/prefix-gnulib-mk \
> +      --replace 'exec perl' 'exec ${perl}/bin/perl'

```suggestion
    # avoid sh re-exec by directly executing the script with perl
    substituteInPlace build-aux/prefix-gnulib-mk \
      --replace '#!/bin/sh' '#!${perl}/bin/perl'
```
