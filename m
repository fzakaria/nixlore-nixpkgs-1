From: "midchildan" <midchildan@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] ncurses: Build standard terminfo dirs into static ncurses
Date: Wed, 15 May 2024 15:12:54 +0000
Message-ID: <311411.rc1601829324@nixpkgs.nixlore.dev>
In-Reply-To: <311411.rc1601721156@nixpkgs.nixlore.dev>
References: <311411@nixpkgs.nixlore.dev> <311411.rc1601721156@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/311411#discussion_r1601829324
X-GitHub-Login: midchildan
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/libraries/ncurses/default.nix b/pkgs/development/libraries/ncurses/default.nix
> @@ -39,7 +39,7 @@ stdenv.mkDerivation (finalAttrs: {
>      ++ lib.optionals stdenv.hostPlatform.isWindows [
>        "--enable-sp-funcs"
>        "--enable-term-driver"
> -  ] ++ lib.optionals (stdenv.hostPlatform.isUnix && stdenv.hostPlatform.isStatic) [
> +  ] ++ lib.optionals (stdenv.hostPlatform.isUnix && (enableStatic || stdenv.hostPlatform.isStatic)) [

The default value for `enableStatic` already is `stdenv.hostPlatform.isStatic`, so no further changes should be necessary.

https://github.com/NixOS/nixpkgs/blob/742eb483001595f27be20c2eee501be8623150fe/pkgs/development/libraries/ncurses/default.nix#L8
