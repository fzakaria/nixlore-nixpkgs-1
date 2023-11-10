From: "6t8k" <6t8k@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] geany: 1.38 -> 2.0
Date: Fri, 10 Nov 2023 00:17:21 +0000
Message-ID: <265362.c1804877721@nixpkgs.nixlore.dev>
In-Reply-To: <265362@nixpkgs.nixlore.dev>
References: <265362@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/265362#issuecomment-1804877721
X-GitHub-Login: 6t8k
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I [proposed a fix](https://github.com/geany/geany/pull/3676) upstream that makes `test_sidebar` skip itself if GTK initialisation fails, which I was hoping to `fetchpatch` if merged, but for now I'm going to patch `tests/Makefile.in` in order to disable the test for the sake of simplicity. If it is merged before this PR but not yet released, we could still switch to `fetchpatch`ing it.

Automake doesn't seem to provide a way to skip specific tests via environment variable or command line arg, thus the patch. Patch unconditionally because the test can run into UB on all platforms. With `XFAIL`, the derivation would not be locally reproducible on Darwin (as the test fails in CI, but not locally), which I'd like to avoid.

Happy to vendor the (proposed) upstream patch though, if that would be preferred. In that case `test_sidebar` would be able to properly run locally, but to make the test not skip itself in CI, a virtual framebuffer would be needed. A number of packages use `xvfb-run` in their `checkPhase`s, but that does not work on Darwin, unfortunately.
