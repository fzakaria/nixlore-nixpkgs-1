From: "kira-bruneau" <kira-bruneau@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: yabridge: wrapper script bug causing plugin failures and DAW crashes
Date: Sat, 29 Mar 2025 17:19:49 +0000
Message-ID: <393868.c2763813361@nixpkgs.nixlore.dev>
In-Reply-To: <393868@nixpkgs.nixlore.dev>
References: <393868@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/393868#issuecomment-2763813361
X-GitHub-Login: kira-bruneau
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Oh thanks for reporting this! `wine64` has been folded into `wine`, but what's specifically breaking is the fixup script that embeds wine as an explicit dependency in the Nix build.

It originally just referenced `wine`, until I introduced a patch to workaround wine staging 9.5, to explicitly use `wine64` for the 64bit host: aa263fc8a00458a08837f7c8753f9c485becaf85.

I just opened a new PR to revert those changes: #394378
