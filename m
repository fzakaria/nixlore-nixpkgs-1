From: "sternenseemann" <sternenseemann@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Build failure: haskell.compiler.ghc{8107,902,92*,94*} on *-darwin
Date: Thu, 20 Mar 2025 20:18:13 +0000
Message-ID: <367686.c2741568846@nixpkgs.nixlore.dev>
In-Reply-To: <367686@nixpkgs.nixlore.dev>
References: <367686@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/367686#issuecomment-2741568846
X-GitHub-Login: sternenseemann
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

LLVM is not the problem and would be trivial to downgrade, the problem (as far as I can tell) concerns clang which is used as assembler on darwin. We inherit it from `stdenv` in various ways which makes this very annoying and ugly to implement. It would be acceptable in principle, though.
