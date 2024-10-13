From: "sodiboo" <sodiboo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/niri: init module
Date: Sun, 13 Oct 2024 17:21:23 +0000
Message-ID: <348193.c2409057641@nixpkgs.nixlore.dev>
In-Reply-To: <348193@nixpkgs.nixlore.dev>
References: <348193@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/348193#issuecomment-2409057641
X-GitHub-Login: sodiboo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

As it stands, a lot of niri users depend on [my `niri-flake`](https://github.com/sodiboo/niri-flake) to install niri (at least a dozen squared, if the star count is an underestimate). We don't want to break those systems suddenly, so the merging of this PR should be coordinated with matching changes in that flake. [I already have some version matching across NixOS releases to ensure it works across incompatible stable/unstable option sets.](https://github.com/sodiboo/niri-flake/blob/0a50b261ac5b6cdcc8eb7921a4f022c92b29d1ab/flake.nix#L481-L495). I'm fine with the maintenance burden of such spaghetti code, if it means a smooth transition for users on `nixos-unstable`. I'm a little worried at how i can detect the difference between nixpkgs where this is merged and before it's merged (eventually, it should just be based on release name, but it'd be really awesome for the niri-flake changes to be merged first, in such a way that it can handle a nixpkgs both with and without this PR merged). At any rate, it's also nice that `24.11` is coming up, so maybe that spaghetti code can be removed from my niri flake sooner rather than later.

Because this should be coordinated with niri-flake (which i maintain), ***do not merge this PR without my approval***.

I will approve this PR eventually, once it (a) has relevant concerns addressed which are limited in scope to nixpkgs (i.e. normal review), and (b) it can be merged smoothly without breaking everything for niri-flake users. in particular, [this module](https://github.com/sodiboo/niri-flake/blob/0a50b261ac5b6cdcc8eb7921a4f022c92b29d1ab/flake.nix#L441-L536) must be updated such that it doesn't cause build failures when this pull request is merged.

It's also worth noting that it's exam season! Which means i might take a while to respond. I'm busy with a lot of schoolwork. Still, I'm gonna try to make sure this PR and the related niri-flake changes are all done by the end of the month, so we can make it into `24.11` (deadline 2024-10-30 before ZHF), since that's gonna be a lot nicer to be able to clean without needing to wait an extra release cycle (or two? from my observations, the two yearly releases are not symmetrical, and deprecation periods seem to be handled differently, but that's just from 23.05 and 23.11; i haven't been around nixos much longer than that and don't know if that was just an abnormal year or what. point of this tangent is that not meeting the 24.11 deadline might add >6mo to that cleanup schedule. but it's not really a big deal. just nice to hit)
