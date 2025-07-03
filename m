From: "TeofilC" <TeofilC@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] haskell-modules/generic-builder.nix: Allow running Haskell tests as passthru.tests
Date: Thu, 03 Jul 2025 19:55:45 +0000
Message-ID: <305958.c3033447744@nixpkgs.nixlore.dev>
In-Reply-To: <305958@nixpkgs.nixlore.dev>
References: <305958@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/305958#issuecomment-3033447744
X-GitHub-Login: TeofilC
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Thanks for taking a look @maralorn! I'll put some more time into this PR in the next few weeks.



> Besides that I still feel like we should try our bests to decouple the derivations as much as possible. e.g. with doCheck = false we possibly need to null the checkPhases stuff in the original derivation so that modifying it does not invalidate the derivation?

Sounds reasonable.



> Would it be possible to do the building of the tests also in the test derivation?

I think the principled option here would be to just have better support for per-component builds in the nixpkgs infra. I think we are already most of the way there with the `buildTarget` option. Then you would have one derivation for the library build, one for the testsuite build and one for the test suite run.

At some point, I want to migrate the nix code at $work from using haskell.nix to the nixpkgs infra, and I'm hoping to get per-component builds working for that along with the sort of stuff in this PR (and ideally I'd like to upstream as much as possible).
