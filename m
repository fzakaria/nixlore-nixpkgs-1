From: "emilazy" <emilazy@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/13] cygwin: add as a cross-compilation target, and get bash.exe to compile
Date: Thu, 07 Nov 2024 05:27:07 +0000
Message-ID: <354137.rc1832072031@nixpkgs.nixlore.dev>
In-Reply-To: <354137.rc1832041590@nixpkgs.nixlore.dev>
References: <354137@nixpkgs.nixlore.dev> <354137.rc1832041590@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/354137#discussion_r1832072031
X-GitHub-Login: emilazy
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/libraries/readline/8.2.nix b/pkgs/development/libraries/readline/8.2.nix
> @@ -35,13 +35,15 @@ stdenv.mkDerivation rec {
> [...]
>    patches = lib.optionals (curses-library.pname == "ncurses") [
>      ./link-against-ncurses.patch
>    ] ++ [
>      ./no-arch_only-8.2.patch
>    ]
>    ++ upstreamPatches
> -  ++ lib.optionals stdenv.hostPlatform.isWindows [
> +  ++ lib.optionals stdenv.hostPlatform.isMinGW [

Just be prepared for the fact that there’s probably a lot of things in the tree that assume the two are disjoint. But it’d be great to deconfuse that along the way.

And hey, it’ll prepare us for when midipix releases in 2038…
