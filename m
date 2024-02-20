From: "999eagle" <999eagle@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/6] python311Packages.spsdk: 2.0.1 -> 2.1.0
Date: Tue, 20 Feb 2024 19:42:34 +0000
Message-ID: <289865.c1954934419@nixpkgs.nixlore.dev>
In-Reply-To: <289865@nixpkgs.nixlore.dev>
References: <289865@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/289865#issuecomment-1954934419
X-GitHub-Login: 999eagle
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Using `nixpkgs-review` I get a build (or rather test) failure for `python311Packages.eventlet` which is a transitive dependency for `python311Packages.spsdk`. Same failure happens if I directly check out 699c68ba and try building `pynitrokey`. Looks to be the same failure @marzipankaiser encountered, so it's most likely not a flaky test.

Here's the build log: https://gist.github.com/999eagle/19f3bca701091abf84eadd37430f88d3

EDIT: Huh. Interestingly enough, `eventlet` itself fails the exact same tests even when building it from the current `nixos-unstable` using `nix-build -A python311Packages.eventlet --check`. I think we're dealing with https://github.com/NixOS/nixpkgs/pull/288357 here. I've cherry-picked that PR onto this one and at least eventlet builds now. Everything else is still compiling. @dotlambda could it be that you're running a linux kernel older than 6.6? That might explain why it builds for you.
