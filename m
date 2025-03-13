From: "qbisi" <qbisi@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/11] slepc: init at 3.22.2
Date: Thu, 13 Mar 2025 23:30:44 +0000
Message-ID: <389678.rc1994428210@nixpkgs.nixlore.dev>
In-Reply-To: <389678.rc1994425203@nixpkgs.nixlore.dev>
References: <389678@nixpkgs.nixlore.dev> <389678.rc1994425203@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/389678#discussion_r1994428210
X-GitHub-Login: qbisi
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/pe/petsc/package.nix b/pkgs/by-name/pe/petsc/package.nix
> @@ -90,20 +91,16 @@ stdenv.mkDerivation rec {
> [...]
> -      patchShebangs ./lib/petsc/bin
> -    ''
> -    + lib.optionalString stdenv.hostPlatform.isDarwin ''
> -      substituteInPlace config/install.py \
> -        --replace /usr/bin/install_name_tool ${cctools}/bin/install_name_tool
> -    '';
> +    substituteInPlace config/example_template.py \
> +      --replace-fail "/usr/bin/env bash" "${bash}/bin/bash"

```
head example_template.py
header="""#!/usr/bin/env bash
# This script was created by gmakegentest.py

@COMMENTS@

@ENV@
```
