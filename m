From: "sternenseemann" <sternenseemann@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Build failure: haskell.compiler.ghc{8107,902,92*,94*} on *-darwin
Date: Mon, 06 Jan 2025 15:13:55 +0000
Message-ID: <367686.c2573318037@nixpkgs.nixlore.dev>
In-Reply-To: <367686@nixpkgs.nixlore.dev>
References: <367686@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/367686#issuecomment-2573318037
X-GitHub-Login: sternenseemann
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Don't touch `useLLVM`, `llvmPackages` nor `buildTargetLlvmPackages`, they concern GHC's LLVM backend for Haskell code gen. You need to override the `stdenv` the derivation uses. This may not be enough, though, as GHC also pulls in `buildPackages.stdenv.cc` which can not be overridden as easily (you'll have to try it, it may not matter during native compilation).
