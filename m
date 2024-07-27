From: "reckenrode" <reckenrode@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] cc-wrapper: fix -Bprefix to not confuse lib/libc++.so and bin/c++
Date: Sat, 27 Jul 2024 14:55:49 +0000
Message-ID: <317224.c2254170773@nixpkgs.nixlore.dev>
In-Reply-To: <317224@nixpkgs.nixlore.dev>
References: <317224@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/317224#issuecomment-2254170773
X-GitHub-Login: reckenrode
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I found https://gitlab.haskell.org/ghc/ghc/-/issues/23138 while investigating the failed built of [fmt][1] on staging-next https://github.com/NixOS/nixpkgs/pull/328673 due to ld64 upgrade in https://github.com/NixOS/nixpkgs/pull/307880, which lead me to this PR.

> @Ericson2314 are you able to help out with a review here, or do you know if any of the other `stdenv.cc` maintainers are more Darwin-focused?

I’m probably the one you want. This seems fine. I did a hacky test modifying `add-flags.sh` in the store to smoke test that it worked (and it did). I reverted that, and I’m now doing a bootstrap build with your commit cherry-picked onto staging-next.

I don’t know if any other cc-wrapper maintainers want to weigh in, but once I confirm it builds, I’ll approve and merge.

[1]: https://hydra.nixos.org/build/267103987
