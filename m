From: "samuela" <samuela@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] python311Packages.{jax,jaxlib,jaxlib-bin}: 0.4.28 -> 0.4.32
Date: Mon, 01 Jul 2024 22:47:15 +0000
Message-ID: <318995.c2201277762@nixpkgs.nixlore.dev>
In-Reply-To: <318995@nixpkgs.nixlore.dev>
References: <318995@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/318995#issuecomment-2201277762
X-GitHub-Login: samuela
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Thanks @vam-google for providing this info!

> I would like to know more about how reproducibility is defined in Nixpkgs, but either way one of hermetic Python's major goals is to actually increase reproducibility.

Nix has two types of build rules, called "derivations" in Nix parlance:
1. Normal derivations, the default: All inputs are pinned/fixed according to their hashes, and the build script itself is pinned according to its hash. The build environment restricts certain kinds of naughty behavior -- eg network access -- to promote stability in the final result. Example: most Nix package builds.
2. Fixed-output derivations (FODs): These derivations are based on a pinned build script, but are executed in an unrestricted environment, so eg network access is fair game. Buuuuut the hash of the output is specified at compile time and verified. Example: [`fetchFromGitHub`](https://ryantm.github.io/nixpkgs/builders/fetchers/#fetchfromgithub).

Our Bazel rule, [`buildBazelPackage`](https://github.com/NixOS/nixpkgs/blob/master/pkgs/build-support/build-bazel-package/default.nix), works by splitting the build into two Nix derivations: a fixed-output [derivation](https://github.com/NixOS/nixpkgs/blob/master/pkgs/build-support/build-bazel-package/default.nix#L113-L202) for `bazel fetch`, and a normal derivation for `bazel build`.

Btw I will shamelessly take this opportunity to draw your attention to https://github.com/NixOS/nixpkgs/issues/321920 in which we have found that the output of the `bazel fetch` step is actually not reproducible. Different users are seeing different hashes (https://github.com/NixOS/nixpkgs/issues/296737). I believe that we have fixed this with https://github.com/NixOS/nixpkgs/pull/323681 (s/o to @SomeoneSerge!), but I'd be curious to hear your thoughts on this since it seems to violate Bazel's claims to reproducibility. Perhaps we're missing something?
