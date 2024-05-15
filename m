From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] ncurses: fix linking with `lld` 17+
Date: Wed, 15 May 2024 11:24:01 +0000
Message-ID: <309887.rc1601451120@nixpkgs.nixlore.dev>
In-Reply-To: <309887.patch.6080bfb6cb05@nixpkgs.nixlore.dev>
References: <309887@nixpkgs.nixlore.dev> <309887.patch.6080bfb6cb05@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/309887#discussion_r1601451120
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/libraries/ncurses/default.nix b/pkgs/development/libraries/ncurses/default.nix
> @@ -24,14 +24,22 @@ stdenv.mkDerivation (finalAttrs: {
> [...]
>      (lib.withFeature (!enableStatic) "shared")
>      "--without-debug"
>      "--enable-pc-files"
>      "--enable-symlinks"
>      "--with-manpage-format=normal"
>      "--disable-stripping"
>      "--with-versioned-syms"
> +  ] ++ lib.optionals lld17Plus [

```suggestion
  ] ++ lib.optionals (stdenv.cc.bintools.isLLVM && lib.versionAtLeast stdenv.cc.bintools.version "17") [
```
the other conditions in that file don't do that either.
