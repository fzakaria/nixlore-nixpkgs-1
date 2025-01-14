From: "TomaSajt" <TomaSajt@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] buildRustPackage: refactor to support finalAttrs pattern
Date: Tue, 14 Jan 2025 22:01:16 +0000
Message-ID: <354999.c2591192413@nixpkgs.nixlore.dev>
In-Reply-To: <354999@nixpkgs.nixlore.dev>
References: <354999@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/354999#issuecomment-2591192413
X-GitHub-Login: TomaSajt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Also, this is a duplicate of #194475, which has at least been reviewed to some extent.

Yes, see the first line of this PR.

This PR is slightly better in the sense that it allows overriding the `cargoLock`. But yes, very similar.

There were a few things I disliked about that PR:

First, is the way it first passes and "invalid" attrset (still has `cargoLock`) to `mkDerivation` and then quickly uses `.overrideAttrs` on the derivation to change it.
Being more explicit and constructing the attrset outside of mkDerivation is more obvious.

Second, (this is mostly just an issue I had with the current builder), it still had the many "unnecesary" defaults. These are present to be able to pass *something* to the fetchers. I used the custom `takeAttrs` function to circumvent this, removing some of this bloat.
