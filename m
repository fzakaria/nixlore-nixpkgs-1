From: "sternenseemann" <sternenseemann@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: pkgsStatic.haskell.compiler.*: unable to install any compiler that is newer than ghc948
Date: Mon, 21 Jul 2025 12:29:45 +0000
Message-ID: <382735.c3096545268@nixpkgs.nixlore.dev>
In-Reply-To: <382735@nixpkgs.nixlore.dev>
References: <382735@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/382735#issuecomment-3096545268
X-GitHub-Login: sternenseemann
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

You should not attempt to build `pkgsStatic.haskell.compiler.ghc984` etc. It is already difficult getting GHC to produce fully static Haskell executables, building a fully statically linked GHC is probably even harder (especially with hadrian). `pkgsStatic` is implemented as cross-compilation from dynamic -> static, hence the assert is triggered.

You likely want to have a look at `pkgsStatic.buildPackages.haskell.compiler.ghc984` (which is the same as `pkgsStatic.haskell.packages.ghc984.ghc`, i.e. the 9.8 compiler we use for building Haskell packages in `pkgsStatic`).
