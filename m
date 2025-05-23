From: "TeofilC" <TeofilC@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] haskell-modules/generic-builder.nix: Allow running Haskell tests as passthru.tests
Date: Fri, 23 May 2025 11:33:01 +0000
Message-ID: <305958.c2904135418@nixpkgs.nixlore.dev>
In-Reply-To: <305958@nixpkgs.nixlore.dev>
References: <305958@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/305958#issuecomment-2904135418
X-GitHub-Login: TeofilC
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Thanks for your comments @maralorn and @wolfgangwalther. I have done some more work on this. I have reworked this to not depend on the list of test suites at eval time.

Instead of having one passthru deriviation for each test suite, we have just one that runs all the test suites. And if no `testTargets` are specified then we simply probe `Setup.hs` to get the list of test suite exes. (Addressing: https://github.com/NixOS/cabal2nix/pull/617#issuecomment-2068082834)

I have updated the PR description and explained the motivation a bit more.

I hope this should address your comments. Let me know if you have some more thoughts.

I haven't tested this in depth yet or added new utilities to `haskell.lib...`. I'm hoping to get some feedback about whether this PR is likely to be accepted with this new direction before putting more time into it.
