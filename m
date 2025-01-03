From: "peeley" <peeley@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: am2rlauncher: The game no longer launches
Date: Fri, 03 Jan 2025 20:32:07 +0000
Message-ID: <370680.c2569780317@nixpkgs.nixlore.dev>
In-Reply-To: <370680@nixpkgs.nixlore.dev>
References: <370680@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/370680#issuecomment-2569780317
X-GitHub-Login: peeley
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

That's a shame. We have to do some `patchelf` surgery on the game binary itself to try and remove dependency on OpenSSL 1.0.0 ([src](https://github.com/AM2R-Community-Developers/AM2R-Autopatcher-Linux/blob/2ae107f65e4502f692612b2aab18f649e967fd65/patcher.sh#L161)). This seemed to work well enough for a while, but it looks like some update somewhere may have broken it - it was working for me across a few different machines until I updated NixOS just now.

I'll do some sleuthing and see what was changed/broken. Fair warning; this package may need to just get marked as `broken`. We kind of lucked out the last time we were able to get it to work with `patchelf` (we're relying on some undocumented behavior/functionality), and we might not get as lucky this time.
