From: "emilazy" <emilazy@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/11] sanitiseHeaderPathsHook: init
Date: Sun, 13 Jul 2025 11:49:17 +0000
Message-ID: <418819.c3066998791@nixpkgs.nixlore.dev>
In-Reply-To: <418819@nixpkgs.nixlore.dev>
References: <418819@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/418819#issuecomment-3066998791
X-GitHub-Login: emilazy
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Could we potentially use the compiler flags instead? I think we could just inject them in `stdenv` at the same time we do the `-I`, right? It would be nice to avoid non‐upstreamable compiler patches where possible. I’m not quite sure why that would be much more likely to run into [the referenced GCC bug](https://gcc.gnu.org/PR111527); maybe @trofi was trying to pass them for every single build input rather than only ones we already inject compiler flags for?

It would break for `#include`s with absolute paths, though, which is unfortunate. But those are probably rare?

Edit: Hmm, the GCC bug report shows paths to individual header files being listed. Surely since it’s a *prefix* map we only need to list top‐level store paths? But then later discussion in the issue shows that it might just be slightly too much in general and push us over the limit, blah. In any case I feel like we ought to be able to use the flags for Clang at least, since it probably doesn’t have this limitation.
