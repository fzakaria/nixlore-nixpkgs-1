From: "maralorn" <maralorn@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] haskell-modules/generic-builder.nix: Allow running Haskell tests as passthru.tests
Date: Mon, 23 Jun 2025 11:14:01 +0000
Message-ID: <305958.r2949672007@nixpkgs.nixlore.dev>
In-Reply-To: <305958@nixpkgs.nixlore.dev>
References: <305958@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/305958#pullrequestreview-2949672007
X-GitHub-Login: maralorn
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I think I am convinced this could be useful and am in favor of moving forward.

I still feel that some tests will fail in this rudimentary separate derivation because of a multitude of unexpected reasons. But we will have to work on that iteratively when we encounter it.

Besides that I still feel like we should try our bests to decouple the derivations as much as possible. e.g. with doCheck = false we possibly need to null the checkPhases stuff in the original derivation so that modifying it does not invalidate the derivation?

Would it be possible to do the building of the tests also in the test derivation?
