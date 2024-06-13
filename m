From: "doronbehar" <doronbehar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] python311Packages.matplotlib: 3.8.4 -> 3.9.0; add a testing derivation to passthru.tests
Date: Thu, 13 Jun 2024 07:38:41 +0000
Message-ID: <319357.c2164858176@nixpkgs.nixlore.dev>
In-Reply-To: <319357@nixpkgs.nixlore.dev>
References: <319357@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/319357#issuecomment-2164858176
X-GitHub-Login: doronbehar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

On CI:

- The `x86_64-darwin` build timed out way before it reached `matplotlib`.
- The `x86_64-linux` build shows up as "neutral", but it passed most of it so it seems, besides a weird error with `installCheckPhase` at the end of `sage` build (from `passthru.tests`).
- The `aarch64-linux` build succeeded, but the `passthru.tests.withOutdatedFreetype` failed as expected also at https://github.com/NixOS/nixpkgs/pull/316041#issuecomment-2159216527 .
- The `aarch64-darwin` hasn't passed yet.

So personally I think it'd be OK to let this cook in `staging`, but it would be nice to get an approval from the maintainers (@lovek323 and @veprbl) regarding the form of the 3.9.0 update (part of the 1st commit of the PR).
