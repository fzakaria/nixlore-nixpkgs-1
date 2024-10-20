From: "jcaesar" <jcaesar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] rust: make pkgsCross.wasi32.rustPlatform.buildRustPackage work
Date: Sun, 20 Oct 2024 05:16:16 +0000
Message-ID: <323161.c2424601628@nixpkgs.nixlore.dev>
In-Reply-To: <323161@nixpkgs.nixlore.dev>
References: <323161@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/323161#issuecomment-2424601628
X-GitHub-Login: jcaesar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Here I'd thought I could finally make progress because found a decent workaround for the mess in the rust build environment setup (namely: do actually use linkers that are either named `*-gcc` or `*-clang` (just like actually passed to rustc). There's a longer rationale in the commit message.)

And already, three new messes have appeared.
* There's now three wasi targets (-p1, -p1-threads, -p2), and that isn't being dealt with anywhere yet, at all
* rustc now uses llvm fired clang, which doesn't build for wasi. (I don't fully understand what's going on)
* rustc started to expect wasi targets to use a built-in linker (i.e. placed at `…/lib/rustlib/x86_64-unknown-linux-gnu/bin/gcc-ld/`). Fixed by a single substituteInPlace, but :/. (Placing a linker in that path is possible, but annoying since `x86_64-unknown-linux-gnu` is a symlink to a different derivation thanks to fastCross)

I think I'll let this rest.
