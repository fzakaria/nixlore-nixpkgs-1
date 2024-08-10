From: "7c6f434c" <7c6f434c@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Build failure: botan3
Date: Sat, 10 Aug 2024 15:08:26 +0000
Message-ID: <333114.c2282181527@nixpkgs.nixlore.dev>
In-Reply-To: <333114@nixpkgs.nixlore.dev>
References: <333114@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/333114#issuecomment-2282181527
X-GitHub-Login: 7c6f434c
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I think the error happens earlier than without libSystem in the original report? Sometimes «bracketing» the weird deps with what should have priority (`libcxx` here) helps, sometimes no — we'll see what OfBorg says about this attempt.

This attempt at a fix does have a strong «play stupid games, win stupid prizes» flavour, but as the change is Darwin-only, either it helps, or not…

I guess the alternative is forcing non-use of sandbox.h, but this requires a macOS user to figure out and gives up a bit of hardening.
