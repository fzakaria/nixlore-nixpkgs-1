From: "sternenseemann" <sternenseemann@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] haskell.compiler.ghc*: use matching CLANG & CC on Darwin with LLVM
Date: Sun, 01 Sep 2024 11:40:56 +0000
Message-ID: <338782.c2323302261@nixpkgs.nixlore.dev>
In-Reply-To: <338782@nixpkgs.nixlore.dev>
References: <338782@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/338782#issuecomment-2323302261
X-GitHub-Login: sternenseemann
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The current issue can be observed best when building

```nix
with import ./. { localSystem = "aarch64-darwin"; }; haskell.lib.compose.overrideCabal { configureFlags = [ "--ghc-option=-v3" ]; } haskell.packages.ghc8107.crypton
```
