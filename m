From: "wolfgangwalther" <wolfgangwalther@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] dropbear: fix pkgsStatic build
Date: Mon, 01 Apr 2024 12:55:52 +0000
Message-ID: <293263.rc1546302915@nixpkgs.nixlore.dev>
In-Reply-To: <293263.patch.e9eb20c7570e@nixpkgs.nixlore.dev>
References: <293263@nixpkgs.nixlore.dev> <293263.patch.e9eb20c7570e@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/293263#discussion_r1546302915
X-GitHub-Login: wolfgangwalther
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/networking/dropbear/default.nix b/pkgs/tools/networking/dropbear/default.nix
> @@ -1,4 +1,4 @@
> -{ lib, stdenv, fetchurl, glibc, zlib, libxcrypt
> +{ lib, stdenv, fetchurl, zlib, libxcrypt
>  , enableStatic ? stdenv.hostPlatform.isStatic

You can remove `enableStatic` and the following two related lines as well:

```
  dontDisableStatic = enableStatic;
  configureFlags = lib.optional enableStatic "LDFLAGS=-static";
```

Those things are handled by `pkgsStatic` nowadays, too, IIRC.
