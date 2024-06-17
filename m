From: "paparodeo" <paparodeo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] libpng: fix build on FreeBSD
Date: Mon, 17 Jun 2024 05:36:52 +0000
Message-ID: <318172.rc1642206197@nixpkgs.nixlore.dev>
In-Reply-To: <318172.patch.e05182c4e83b@nixpkgs.nixlore.dev>
References: <318172@nixpkgs.nixlore.dev> <318172.patch.e05182c4e83b@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/318172#discussion_r1642206197
X-GitHub-Login: paparodeo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/libraries/libpng/default.nix b/pkgs/development/libraries/libpng/default.nix
> @@ -22,6 +22,12 @@ in stdenv.mkDerivation (finalAttrs: {
> [...]
>    postPatch = whenPatched "gunzip < ${patch_src} | patch -Np1";
> 
> +  # feenableexcept is locked behind BSD_VISIBLE on FreeBSD, but enabling it
> +  # messes up basically everything else. Just punt on implicit declarations.
> +  env.CFLAGS = lib.optionalString stdenv.hostPlatform.isFreeBSD ''
> +    -Wno-implicit-function-declaration
> +  '';
> +

can avoid mass rebuilds by using `configureFlags` and then this change can go into master.

```suggestion
  configureFlags = lib.optionals stdenv.hostPlatform.isFreeBSD [
    # feenableexcept is locked behind BSD_VISIBLE on FreeBSD, but enabling it
    # messes up basically everything else. Just punt on implicit declarations.
    "CFLAGS=-Wno-implicit-function-declaration"
  ];

```
