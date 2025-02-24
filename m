From: "jopejoe1" <jopejoe1@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] libcdio: 2.1.0 -> 2.2.0
Date: Mon, 24 Feb 2025 21:49:12 +0000
Message-ID: <384619.rc1968464721@nixpkgs.nixlore.dev>
In-Reply-To: <384619.rc1967395867@nixpkgs.nixlore.dev>
References: <384619@nixpkgs.nixlore.dev> <384619.rc1967395867@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/384619#discussion_r1968464721
X-GitHub-Login: jopejoe1
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/libraries/libcdio/default.nix b/pkgs/development/libraries/libcdio/default.nix
> @@ -14,29 +13,13 @@
> [...]
>    pname = "libcdio";
> -  version = "2.1.0";
> +  version = "2.2.0";
>  
>    src = fetchurl {
> -    url = "mirror://gnu/libcdio/libcdio-${version}.tar.bz2";
> -    sha256 = "0avi6apv5ydjy6b9c3z9a46rvp5i57qyr09vr7x4nndxkmcfjl45";
> +    url = "https://github.com/libcdio/libcdio/releases/download/${version}/${pname}-${version}.tar.bz2";

Toke a look at it and got it to build with `fetchFromGitHub` with the following things:

- adding `autoreconfHook` and `texinfo` to `nativeBuildInputs`
- adding  `(lib.enableFeature true "maintainer-mode")` to the configureFlags
- creating a `doc/version.texi` file in `postPatch` with the following content:

```tex
@set UPDATED 8 January 2025
@set UPDATED-MONTH January 2025
@set EDITION 2.2.0
@set VERSION 2.2.0
```
