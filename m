From: "sternenseemann" <sternenseemann@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] haskell.packages.ghc983.haskell-language-server: unbreak
Date: Sun, 10 Nov 2024 14:33:26 +0000
Message-ID: <354305.c2466759275@nixpkgs.nixlore.dev>
In-Reply-To: <354305@nixpkgs.nixlore.dev>
References: <354305@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/354305#issuecomment-2466759275
X-GitHub-Login: sternenseemann
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> (Now from reading over it, I guess `ghc98` is not ghc 9.8.3 but ghc 9.8.2. But then the patch should still have failed, right?)

Yes, you would have tested GHC 9.8.2, though I can't explain why the patch would apply in that case…

I just tested `haskell.packages.ghc983.haskell-language-server` which fails before reaching the final derivation in `ghcide`. That's when I noticed the patch situation.

Usually building the affected package(s) and obvious reverse dependencies is enough. In the case of things like HLS it's probably also wise to test other versions of GHC, though this patch was low risk.
