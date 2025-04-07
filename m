From: "bpeetz" <bpeetz@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] redlib: 0.35.1-unstable-2024-11-01 -> 0.36.0
Date: Mon, 07 Apr 2025 14:54:07 +0000
Message-ID: <393696.c2783624662@nixpkgs.nixlore.dev>
In-Reply-To: <393696@nixpkgs.nixlore.dev>
References: <393696@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/393696#issuecomment-2783624662
X-GitHub-Login: bpeetz
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The problem with the `git cherry-pick -x` part is that the difference between release-24.11 and master contains some treewide commits and some updates that were backported without actually backporting all commits leading to the update. Both of these require the usage of something like `git checkout <sha> -p -- ./pkgs/by-name/re/redlib/package.nix` (because the cherry-pick does not apply at all), which seems to involved for me considering that the 25.05 release is rather close. As such I think it is easier to let this backport be and wait for the 25.05 release.

Regarding the security vulnerability that motivated my attempt in the first place: [It](https://github.com/redlib-org/redlib/security/advisories/GHSA-g8vq-v3mg-7mrg) is a Denial of Service, which does not really sound like a problem considering that redlib is since circa 5 months in a useless state on stable. As such, the chance that someone still runs redlib from stable is rather slim.
