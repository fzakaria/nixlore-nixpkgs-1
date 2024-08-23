From: "emilazy" <emilazy@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] python3Packages.matrix-nio: permit insecure Olm during check phase
Date: Fri, 23 Aug 2024 06:10:55 +0000
Message-ID: <336694.c2306362045@nixpkgs.nixlore.dev>
In-Reply-To: <336694@nixpkgs.nixlore.dev>
References: <336694@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/336694#issuecomment-2306362045
X-GitHub-Login: emilazy
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

~~Ah, sorry for dropping the ball on this.~~ (I was thinking of another package!) I agree that we should solve this. We should also backport the fix to 24.05 before I merge https://github.com/NixOS/nixpkgs/pull/335189.

We could also just do one of these:

* Re‐enumerate the optional dependencies again with the override for `olm`, since there aren’t that many.
* Define `e2eDeps = python-olm': [ atomicwrites … python-olm' … ]` and use it appropriately for both values.
* Skip all of this and don’t make Hydra build libolm again and just disable the libolm‐requiring tests since after all that’s not exactly a “first‐class” supported code path now.

I think I’d prefer any one of them, since they’re simpler than the construction here.
