From: "scvalex" <scvalex@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] Add `buildArch` flag to translateLocally for controlling AVX512
Date: Tue, 11 Mar 2025 21:22:59 +0000
Message-ID: <385549.c2715737982@nixpkgs.nixlore.dev>
In-Reply-To: <385549@nixpkgs.nixlore.dev>
References: <385549@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/385549#issuecomment-2715737982
X-GitHub-Login: scvalex
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Oh, that's interesting.  Thank you for the explanation!

I see why we can't use `enableAvx512 ? stdenv.hostPlatform.avx512Support` without changing the status quo, but maybe we can do the next best thing.  How about the following?

1. We make a new `translateLocallyGen` package that has the flag configurable in the above way.  In practice, this would get built by hydra without avx512.
2. We change the current `translateLocally` package to just invoke the above one while hardcoding the flag to `true`.

At some later date when the hydra builders specify all their parameters fully, we remove the override from `translateLocally` and make the two packages identical.
