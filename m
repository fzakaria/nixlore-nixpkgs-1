From: "JackKelly-Bellroy" <JackKelly-Bellroy@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: pkgsStatic.haskell.compiler.*: unable to install any compiler that is newer than ghc948
Date: Mon, 21 Jul 2025 02:38:58 +0000
Message-ID: <382735.c3095063742@nixpkgs.nixlore.dev>
In-Reply-To: <382735@nixpkgs.nixlore.dev>
References: <382735@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/382735#issuecomment-3095063742
X-GitHub-Login: JackKelly-Bellroy
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I have a similar but related problem that led me to try and build `pkgsStatic.haskell.compiler.ghc{98,910,...}`. I want a GHC build that satisfies native dependencies from `pkgsStatic`, compiling and linking against a fully static musl libc. Getting everything from `pkgsStatic` and building on `x86_64-linux` seemed like the simplest way to do this, except for the fact that modern versions of GHC, nixpkgs gates this configuration behind an assertion failure.

More concretely: work currently builds static Haskell binaries for deployment using `haskell.nix`, which generally does so by asking people to use the `pkgsCross.musl64` package set, which IOG's nixpkgs overlay tweaks heavily to make more packages build statically. This misses out on some static-building support that is already present in `nixpkgs`, where `pkgsStatic` generally has a better `stdenv` for this sort of thing. (Example: `pkgsStatic` tends to be better at passing `--enable-static --disable-shared` to `autoconf`-generated `configure` scripts, and the `nixpkgs-25.05` packaging of `postgresql` is not building properly through `pkgsCross` for us any more.)

IOG are doing something different in their overlays, as `nixpkgs` sets using their overlay will attempt and fail to build GHCs through `pkgsStatic` instead of aborting at eval time, but I haven't had time to chase things down over there (and it's off-topic for this issue anyway).

Getting a `pkgsCross` compiler to work well in the fully static environment seems like a lot of whack-a-mole to fix individual packages, whereas if we could get a GHC that built correctly on `pkgsStatic`, that would let us inherit all of the work already done.
