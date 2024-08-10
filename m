From: "emilazy" <emilazy@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] libgit2: introduce libgit2_1_8 attribute and init at 1.8.1; cargo-generate: 0.21.1 -> 0.21.3
Date: Sat, 10 Aug 2024 17:10:52 +0000
Message-ID: <333660.c2282213009@nixpkgs.nixlore.dev>
In-Reply-To: <333660@nixpkgs.nixlore.dev>
References: <333660@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/333660#issuecomment-2282213009
X-GitHub-Login: emilazy
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

We can introduce another attribute if necessary, though of course we don’t want to let version proliferation go on for longer than necessary. If it’s blocking the Rust stuff, then that’s probably for the best, as the number of rebuilds here is high enough that this would need to go to `staging` and couldn’t land for a few weeks anyway.

My proposal:

1. Introduce `libgit2_1_8` into `master` with this PR today; use it for Rust work.
2. Make a new PR targeting `staging` that renames `libgit2` to `libgit2_1_7` and `libgit2_1_8` to `libgit2`.
3. Rather than trying to build everything upfront, we can deal with the carnage during the next staging cycle and flip anything that blows up back to `libgit2_1_7` if necessary. Of course, your help to triage would be welcome here; we hang out in the [Staging room](https://matrix.to/#/#staging:nixos.org) on Matrix.
4. Remove `libgit2_1_7` as soon as we can.
