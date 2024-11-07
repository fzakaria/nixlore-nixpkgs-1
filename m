From: "emilazy" <emilazy@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/13] cygwin: add as a cross-compilation target, and get bash.exe to compile
Date: Thu, 07 Nov 2024 04:58:46 +0000
Message-ID: <354137.rc1832054779@nixpkgs.nixlore.dev>
In-Reply-To: <354137.rc1832041590@nixpkgs.nixlore.dev>
References: <354137@nixpkgs.nixlore.dev> <354137.rc1832041590@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/354137#discussion_r1832054779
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

I guess this could be something like `(stdenv.hostPlatform.isWindows && !stdenv.hostPlatform.isUnix)` if we wanted to mark Cygwin as the technically‐correct Windows + Unix and confuse everyone for the rest of time?

(Because after all there could theoretically be e.g. an MSVC platform too…)
