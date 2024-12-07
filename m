From: "Ma27" <Ma27@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] zfs: warnIf kernel is not LTS, add LTS flag to kernels
Date: Sat, 07 Dec 2024 22:35:43 +0000
Message-ID: <361573.c2525330999@nixpkgs.nixlore.dev>
In-Reply-To: <361573@nixpkgs.nixlore.dev>
References: <361573@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/361573#issuecomment-2525330999
X-GitHub-Login: Ma27
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

So, let me quickly share a bunch of thoughts on the whole kernel removal thing: I'm heavily torn between two aspects:

* I acknowledge the need for an (almost) "ready-to-use" `linux_X_Y` attribute without the need to use `buildLinux` (after skimming through the NixOS manual it doesn't even seem documented).
* NixOS generally doesn't maintain dead versions on its own and I don't see that this will change for e.g. the kernel anytime soon (especially on unstable). That being said, insecure packages aren't getting tested, so these are effectively dead code (and - well - we can keep it, but I don't see the kernel maintainers providing support for that, so people are on their own as soon as these fail to build).

The obvious part is that we have a documentation problem: I did an abysmal job in making it clear from the manual which versions are provided (on which NixOS branches and how long). I mean, I regularly fail to find the section even though I wrote it! `buildLinux` doesn't seem mentioned at all. So no matter what we'll do, I'll try to get some time to improve the section (and cross-reference it from other sources).

With that in place, do people consider this enough of an escape hatch?
Also, what do the others here, especially the other kernel maintainers think? I'm somewhat unsure between the two aspects above.
