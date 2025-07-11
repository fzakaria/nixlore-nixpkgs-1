From: "sternenseemann" <sternenseemann@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Build failure: haskell.compiler.ghc{8107,902,92*,94*} on *-darwin
Date: Fri, 11 Jul 2025 09:29:38 +0000
Message-ID: <367686.c3061505160@nixpkgs.nixlore.dev>
In-Reply-To: <367686@nixpkgs.nixlore.dev>
References: <367686@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/367686#issuecomment-3061505160
X-GitHub-Login: sternenseemann
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I've opened a [clang bug report for this](https://github.com/llvm/llvm-project/issues/148170), in case LLVM would consider this a bug. Even if they do, it'll probably not help us much since it'd be a while until we upgrade to LLVM 21/22.

My feeling is that the best way forward is to try and port everything relevant to GHC >= 9.4 and to drop GHC < 9.4 which our [new policy would allow](https://github.com/NixOS/nixpkgs/pull/409512).

If someone wants to backport the fixes to < 9.4, be my guest, but it looks to be very hard, unfortunately.
