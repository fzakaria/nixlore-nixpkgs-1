From: "RossComputerGuy" <RossComputerGuy@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/13] cygwin: add as a cross-compilation target, and get bash.exe to compile
Date: Thu, 07 Nov 2024 04:35:49 +0000
Message-ID: <354137.rc1832041545@nixpkgs.nixlore.dev>
In-Reply-To: <354137.patch.c0b60f38d178@nixpkgs.nixlore.dev>
References: <354137@nixpkgs.nixlore.dev> <354137.patch.c0b60f38d178@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/354137#discussion_r1832041545
X-GitHub-Login: RossComputerGuy
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/libraries/readline/8.2.nix b/pkgs/development/libraries/readline/8.2.nix
> @@ -3,7 +3,7 @@
>  , updateAutotoolsGnuConfigScriptsHook
>  , ncurses, termcap
>  , curses-library ?
> -    if stdenv.hostPlatform.isWindows
> +    if stdenv.hostPlatform.isMinGW

What's the exact reason for changing from checking for windows in general to mingw? Would `isWindows || isMinGW` work better?
