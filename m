From: "Yarny0" <Yarny0@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] gnupatch: 2.7.6 -> 2.8
Date: Wed, 21 May 2025 05:54:49 +0000
Message-ID: <398071.r2856382642@nixpkgs.nixlore.dev>
In-Reply-To: <398071@nixpkgs.nixlore.dev>
References: <398071@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/398071#pullrequestreview-2856382642
X-GitHub-Login: Yarny0
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Approved.

#### Review per https://github.com/NixOS/nixpkgs/tree/ac12db5260481cf02900851bd3b3fe5a999a809c/pkgs#package-updates

##### Reviewed points

- [x] package name fits guidelines
- [x] package version fits guidelines
- [x] package builds on `x86_64-linux`
- [x] executables tested on ARCHITECTURE
- [ ] all depending packages build
- [ ] patches have a comment describing either the upstream URL or a reason why the patch wasn't upstreamed
- [ ] patches that are remotely available are fetched rather than vendored

##### Comments

I'm currently bisecting through a staging cycle for reasons unrelated to the pull request at hand.  For this I regularly have to rebuild 3000+ packages, down from stdenv.

To test the pull request at hand, I simply cherry-picked the commit on top of [one of the commits](https://github.com/NixOS/nixpkgs/pull/407315/commits/ac12db5260481cf02900851bd3b3fe5a999a809c) that git bisect told me to investigate, then rebuilt a nixos configuration that includes X11/Xfce/Plasma5.  It took a day, but I'm sure that the new gnupatch was used more than 100 times during that rebuild.  No package failed.

So I'm very confident that the pull request at hand does not cause any major breakage, and I recommend merging it.

Reviewed-by: Yarny0 <Yarny0@users.noreply.github.com>
