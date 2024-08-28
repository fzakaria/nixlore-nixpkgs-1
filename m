From: "emilazy" <emilazy@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] ffmpeg: ffmpeg_6 -> ffmpeg_7
Date: Wed, 28 Aug 2024 13:42:56 +0000
Message-ID: <337855.c2315357830@nixpkgs.nixlore.dev>
In-Reply-To: <337855@nixpkgs.nixlore.dev>
References: <337855@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/337855#issuecomment-2315357830
X-GitHub-Login: emilazy
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> This generally LGTM but we need to do a little more QA as we should verify that we don't cause any additional build failures by doing this.
>
> Building an entire eval on at least one Linux platform would be on order. Technically, I think building direct dependants ought to be enough but I don't immediately know how to realise that.

It’s normal for a bunch of stuff to break during the `staging` cycle (otherwise nothing would ever get merged into staging; cf. https://github.com/NixOS/nixpkgs/issues/332957). The dependency graph here is many many thousands of packages so it’s not practical to do a complete rebuild.

Building all direct reverse dependencies would be nice, but is hard to compute (I tried @trofi’s `arevdeps.nix` script for https://github.com/NixOS/nixpkgs/pull/337624 but it started building a bunch of stuff at eval time for some reason, so I gave up and grepped the tree to get a rough approximation instead)  If I could compute a reasonable reverse dependency list I would try, but we get together to run Hydra builds and fix most of it before it hits `master` for a reason :) Doing everything ahead of time doesn’t scale once you touch a sufficiently large number of packages.

I am active in the Staging Matrix room and will be monitoring [the reports](https://malob.github.io/nix-review-tools-reports/) for regressions this causes to make sure I can update, patch, or pin them before the staging cycle is merged. Hopefully the instructions I gave at the start of the PR will help distribute the work, too. (There will probably be some regressions left over that don’t block the channel and that nobody noticed, but that’s pretty normal for `staging` and they can be fixed as they come up – or if nobody at all notices that the package is broken, that’s a pretty good sign that it’s unused and should be removed anyway…)
