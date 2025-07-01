From: "KAction" <KAction@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/6] Fix build with gcc-15 for some core software
Date: Tue, 01 Jul 2025 13:32:58 +0000
Message-ID: <421115.rc2177621826@nixpkgs.nixlore.dev>
In-Reply-To: <421115.rc2177497037@nixpkgs.nixlore.dev>
References: <421115@nixpkgs.nixlore.dev> <421115.rc2177497037@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/421115#discussion_r2177621826
X-GitHub-Login: KAction
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/libraries/ncurses/default.nix b/pkgs/development/libraries/ncurses/default.nix
> @@ -95,6 +95,9 @@ stdenv.mkDerivation (finalAttrs: {
>        # which assumes that your openbsd is from the 90s, leading to a truly awful compiler/linker configuration.
>        # No, autoreconfHook doesn't work.
>        "--host=${stdenv.hostPlatform.config}${stdenv.cc.libc.version}"
> +    ]
> +    ++ lib.optionals (stdenv.cc.isGNU && lib.versionAtLeast stdenv.cc.version "15.0") [

Added comment into ncurses patch.
