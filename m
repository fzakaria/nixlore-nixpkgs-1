From: "martinetd" <martinetd@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Rust 1.80.0 breaks some packages
Date: Sat, 10 Aug 2024 04:14:44 +0000
Message-ID: <332957.c2279065304@nixpkgs.nixlore.dev>
In-Reply-To: <332957@nixpkgs.nixlore.dev>
References: <332957@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/332957#issuecomment-2279065304
X-GitHub-Login: martinetd
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I have no problem updating the time dependency of a package, but I don't have the time to figure out how to test it actually works (yes it's in staging-next ~~but that doesn't have a binary cache afaik and I can't rebuild the world on my machine and 30889c3463e6 ("cargo,clippy,rustc,rustfmt: 1.79.0 -> 1.80.0") doesn't cherry-pick.~~ EDIT: which apparently has a cache, but it's still a pretty high barrier of execution)

Having rust 1.80 optionally in tree while that mess is sorted out would be greatly appreciated so one could just change the rust build input to test  (or alternatively if you have any other simple way of testing that doesn't require too much computing and storage I'll be happy to confirm...)

In my particular case:
 - `time` is listed in `cargo tree` for anki as well so I don't understand how anki-sync-server was listed here but not anki? Also something I can't test.
 - upstream has already updated time as part of their routine updating and the next release will be fine, so just having a couple extra weeks might also have been enough to get a new release... The time span was just too short since the time update.

Anyway, I'll just open a PR anyway once the build finishes with rust 1.79 in a few hours...
