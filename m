From: "emilazy" <emilazy@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] lib/attrsets: make getFirstOutput support strings
Date: Mon, 26 May 2025 00:04:08 +0000
Message-ID: <410779.c2908178460@nixpkgs.nixlore.dev>
In-Reply-To: <410779@nixpkgs.nixlore.dev>
References: <410779@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/410779#issuecomment-2908178460
X-GitHub-Login: emilazy
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> This works fine:
> 
> ```nix
> nix-repl> :b stdenv.mkDerivation { name = "test"; stictDeps = true; buildInputs = [ sdl2-compat ]; dontUnpack = true; configurePhase = "sdl2-config --help"; }     
> ...
>        > Usage: /nix/store/3r1cplqpqfxc3j3my2ma0l311rs932qy-sdl2-compat-2.32.54-dev/bin/sdl2-config [--prefix[=DIR]] [--exec-prefix[=DIR]] [--version] [--cflags] [--libs]
> ...
> ```
> 
> What's the use case for `getBin`?

It does not work if `strictDeps` is spelled correctly.
