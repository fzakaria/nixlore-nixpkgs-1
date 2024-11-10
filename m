From: "wolfgangwalther" <wolfgangwalther@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/10] python3Packages: don't depend on setup hooks' bash eval (part with fewer rebuilds)
Date: Sun, 10 Nov 2024 15:27:06 +0000
Message-ID: <354811.c2466777135@nixpkgs.nixlore.dev>
In-Reply-To: <354811@nixpkgs.nixlore.dev>
References: <354811@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/354811#issuecomment-2466777135
X-GitHub-Login: wolfgangwalther
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Hm, can't reproduce it on aarch64-darwin, x86_64-darwin or x86_64-linux. `pkgsCross.aarch64-multiplatform.conan` builds for me - no surprise, because the tests are not run, I think. Don't have a aarch64-linux box available.

> `github:NixOS/nixpkgs#legacyPackages.aarch64-linux.conan` already builds on `master`, and the build seems to be inside the binary cache. It is a new failure.

Could you try to rebuild this with `--check`? Just to confirm that the test is not flaky somehow.

Alternatively, could you try to apply *just* the change to conan's file on master - to make sure we're looking at the right change here and it's not a different change in another file that causes this?

If the removal of `-n` really causes that... that would be odd.
