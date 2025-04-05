From: "wolfgangwalther" <wolfgangwalther@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/8] postgresql: always build with JIT enabled
Date: Sat, 05 Apr 2025 11:48:51 +0000
Message-ID: <391950.c2780680160@nixpkgs.nixlore.dev>
In-Reply-To: <391950@nixpkgs.nixlore.dev>
References: <391950@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/391950#issuecomment-2780680160
X-GitHub-Login: wolfgangwalther
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I now fixed `pkgsStatic` by disabling JIT and applying another fix for building `libpq.so`, see code for rationale. The reason this comes up after changing from GCC to Clang is the difference between `--gc-sections` and LTO, there are slightly different symbols remaining afterwards and in the case of LTO, this made a check in upstream's Makefile trip.

I also had to adjust the outputChecks a bit, they now correctly deal with and without `jitSupport`.

Had to rebase after the treewide nixfmt run, to resolve conflicts. Now running extensive builds on all kinds of platforms / package sets again to make sure we don't break anything.
