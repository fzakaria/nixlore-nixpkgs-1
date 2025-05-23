From: "sternenseemann" <sternenseemann@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Build failure: haskell.compiler.ghc{8107,902,92*,94*} on *-darwin
Date: Fri, 23 May 2025 09:01:41 +0000
Message-ID: <367686.c2903771991@nixpkgs.nixlore.dev>
In-Reply-To: <367686@nixpkgs.nixlore.dev>
References: <367686@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/367686#issuecomment-2903771991
X-GitHub-Login: sternenseemann
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I was able to diagnose the issue. Fixing it on the Haskell side is easy for GHC 9.4 which fixes that version of GHC on x86_64-darwin (only). Unfortunately, the relevant patch is nontrivial to backport to GHC  < 9.2 which hasn't been done yet.

#410085.
