From: "aduh95" <aduh95@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Build failure: nodejs 20.19.0
Date: Fri, 16 May 2025 12:26:56 +0000
Message-ID: <402079.c2886580915@nixpkgs.nixlore.dev>
In-Reply-To: <402079@nixpkgs.nixlore.dev>
References: <402079@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/402079#issuecomment-2886580915
X-GitHub-Login: aduh95
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> How can a package with failing tests reach the stable nixpkgs channel? Honest question, I'm relatively new to nix and I always thought that this sort of issue could only happen in the unstable channel.

> Side rant: 24.11 is supposed to be stable, IMHO, we should have reverted the update of nodejs that happened in [#390465](https://github.com/NixOS/nixpkgs/pull/390465) weeks ago instead of keeping 24.11 broken all this time while waiting for a fix to be tested and land.


In this occurrence, that wouldn't help, the failure is here because Apple has pushed a macOS update which broke the Node.js test. The time it takes for

1. the test failure to be detected by a Node.js contributor, investigated, and for a fix to be sent as a PR to nodejs/node
2. the Node.js PR to be reviewed & merged
3. the fix to be included in a Node.js release (it takes extra long for LTS releases) – not exactly relevant in this case, the nodejs was patched to include the fix without waiting for new Node.js releases.
4. the nodejs packages to be updated via a PR to nixOS/nixpkgs
5. the nixpkgs PR to be reviewed & merged
6. the nodejs package change to be backported via another PR to nixOS/nixpkgs
7. the backport PR to be reviewed & merged
8. the `staging-24.11` branch to be merged into `release-24.11`

FWIW every step but the latter has happened.

Note that the fact it takes a long time for any change to reach the stable channel is a feature, not a bug, though in this case it's unfortunate that it means when something that's not controlled by Nix makes a breaking change (in this case, macOS), it can take a while for the fix to reach the stable channel.



> The merge happens to master, and we have still falling build, but with another error
> https://hydra.nixos.org/build/297019491

That's unrelated, this issue is about 24.11, failures on `master` would need a separate discussion.
