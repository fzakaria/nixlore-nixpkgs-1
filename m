From: "alyssais" <alyssais@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] ncurses: fix linking with `lld` 17+
Date: Wed, 15 May 2024 14:43:12 +0000
Message-ID: <309887.rc1601783388@nixpkgs.nixlore.dev>
In-Reply-To: <309887.rc1601451120@nixpkgs.nixlore.dev>
References: <309887@nixpkgs.nixlore.dev> <309887.rc1601451120@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/309887#discussion_r1601783388
X-GitHub-Login: alyssais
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

I think it would be good to move this to the end too, so all the -- flags are together, followed by environment variable overrides.  Otherwise it's difficult to see whether a variable has already been set.
