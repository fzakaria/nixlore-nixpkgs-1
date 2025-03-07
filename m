From: "NickCao" <NickCao@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] python312Packages.netgen: rename to python312Packages.netgen-mesher
Date: Fri, 07 Mar 2025 13:46:51 +0000
Message-ID: <387902.rc1985089383@nixpkgs.nixlore.dev>
In-Reply-To: <387902.patch.a87386935316@nixpkgs.nixlore.dev>
References: <387902@nixpkgs.nixlore.dev> <387902.patch.a87386935316@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/387902#discussion_r1985089383
X-GitHub-Login: NickCao
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ne/netgen/package.nix b/pkgs/by-name/ne/netgen/package.nix
> @@ -78,6 +78,12 @@ stdenv.mkDerivation (finalAttrs: {
> [...]
>        --replace-fail ''\'''${CMAKE_INSTALL_PREFIX}/''${NG_INSTALL_DIR_PYTHON}' \
>                       ''\'''${CMAKE_INSTALL_PREFIX}/''${NG_INSTALL_DIR_PYTHON}:$ENV{PYTHONPATH}'
> +
> +    substituteInPlace ng/ng.tcl \
> +      --replace-fail "libnggui" "$out/lib/libnggui"
> +
> +    substituteInPlace ng/onetcl.cpp \
> +      --replace-fail "libnggui" "$out/lib/libnggui"

```suggestion

    substituteInPlace ng/ng.tcl ng/onetcl.cpp \
      --replace-fail "libnggui" "$out/lib/libnggui"
```
