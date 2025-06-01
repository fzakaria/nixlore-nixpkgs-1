From: "me-and" <me-and@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Build failure: `tests.fetchgit.fetchTags`
Date: Sun, 01 Jun 2025 16:10:25 +0000
Message-ID: <412967.c2927469650@nixpkgs.nixlore.dev>
In-Reply-To: <412967@nixpkgs.nixlore.dev>
References: <412967@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/412967#issuecomment-2927469650
X-GitHub-Login: me-and
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

In case it's of interest, I've been doing my `git describe` wrangling by using the `preFetchHook` argument to `fetchgit` to set `NIX_PREFETCH_GIT_CHECKOUT_HOOK`. There's a slightly scrappy example at https://github.com/me-and/nix-git-ci/blob/682bc07985a2432e8d02ab8762151c898427d556/git.nix#L121 and https://github.com/me-and/nix-git-ci/blob/682bc07985a2432e8d02ab8762151c898427d556/git.nix#L26-L47 -- the `make` commands call `git describe` under the covers. Obviously that requires moving a bunch of the build processing to before the FOD hash is calculated, which is going to be undesirable if the build steps are non-trivial.

That repo is also how I spotted this build failure: it's regularly running tests, including the fetchgit tests, against Git built from the tip of the upstream Git project.
