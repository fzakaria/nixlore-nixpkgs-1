From: "TeofilC" <TeofilC@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] pkgsStatic.haskellPackages: fix TemplateHaskell
Date: Thu, 07 Aug 2025 10:51:57 +0000
Message-ID: <383165.c3163567944@nixpkgs.nixlore.dev>
In-Reply-To: <383165@nixpkgs.nixlore.dev>
References: <383165@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/383165#issuecomment-3163567944
X-GitHub-Login: TeofilC
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> will we only be able to implement this for, let's say, GHC 9.14 going forward?

I think that would be the most reasonable thing to do.

I don't have a comprehensive understanding of the whole build process, but I made a lot of changes to the bootstrapping for `template-haskell` in GHC-9.12 [^1]. I think handling both the old and the new version of things would take a bit of work, and I imagine a lot of other bits would be similar.

EG:
- base was wired-in before 9.12
- ghc-bignum was special before 9.14 but is now just re-exports from ghc-internal

[^1]: If someone was implementing this, I would be happy to answer any questions about template-haskell bootstrapping. The current implementation is much better than what we had before, but it is still somewhat non-trivial.
