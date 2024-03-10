From: "flokli" <flokli@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] Initial RK3588 support in nixpkgs
Date: Sun, 10 Mar 2024 12:16:00 +0000
Message-ID: <292667.c1987206898@nixpkgs.nixlore.dev>
In-Reply-To: <292667@nixpkgs.nixlore.dev>
References: <292667@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/292667#issuecomment-1987206898
X-GitHub-Login: flokli
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@thefossguy You can't target master now, as doesn't have the uboot bump from https://github.com/NixOS/nixpkgs/pull/292757.

You'd need to wait for this to [bubble through an entire staging cycle and all the channels](https://nixpk.gs/pr-tracker.html?pr=292757) which would take quite some time.

That's why I'm proposing to have this PR target staging as well, so ideally both PRs end up in the same (next) staging cycle.

Another alternative would be to remove all introduced package attributes calling `buildUBoot` from this PR, effectively reducing it to the introduction of `rkbin` and `armTrustedFirmwareRK3588`, merging that to master, and introducing the different u-boot builds once the staging cycle completed (in a separate PR).

Note I manually cherry-picked your changes from here into my own config-repo, and got the Turing RK1 to boot (using a slightly more recent, not-yet-released u-boot - but with the same patch that landed) - so all the `rkbin` and arm TF bits seem to work.

I think this PR should be quite uncontroversial to merge to staging, once it's rebased.
