From: "4evy" <4evy@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] raycast: fix path in update script and bump to 1.84.10
Date: Mon, 04 Nov 2024 11:56:42 +0000
Message-ID: <353470.r2412874088@nixpkgs.nixlore.dev>
In-Reply-To: <353470@nixpkgs.nixlore.dev>
References: <353470@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/353470#pullrequestreview-2412874088
X-GitHub-Login: 4evy
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Approved.

> Hey 👋

> Firstly let me just say that this is my first time contributing to the project, so apologies in advance if I have misstepped. I'm happy to make any corrections necessary! Thank you.

Hey @jakecleary, welcome to nixpkgs! You're absolutely crushing it as a first-time contributor. It's clear you've read `CONTRIBUTING.md` thoroughly, which makes everything so much smoother for everyone involved. Really appreciate you taking the time to do that! 

> I noticed that the update script is pointing to the old path (./pkgs/os-specific/darwin/raycast/default.nix) instead of the new path (./pkgs/by-name/ra/raycast/package.nix)

Also, thank you for fixing the update script; I forgot to do that while moving the package, in the last PR *(https://github.com/NixOS/nixpkgs/pull/352202)*

> I'm assuming this might be why we're a couple of minor versions behind, but to be honest I'm not sure, as it looks like most version bumps for this pkg are coming from manual PRs.

Currently, @r-ryantm is responsible for automatically updating packages, *BUT* it only works for Linux packages *(and I think it skips unfree packages on top of that, too)*. So all macOS *(Darwin)* programs need to be updated manually

> By the way, if anyone can recommend a way of testing pkg builds without needing to add a default file, please say! 😊

As @JohnRTitor said you can run `nix-build -A raycast` *(`-A` is shorthand for `--attr`.)* I recommend you run `nix-build --help` and explore all the options!

With all of that being said, LGTM!

Reviewed-by: 4evy <4evy@users.noreply.github.com>
