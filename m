From: "AndersonTorres" <AndersonTorres@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/6] Revert "{citra,yuzuPackages}: remove package"
Date: Wed, 13 Mar 2024 18:40:28 +0000
Message-ID: <295587.c1995336885@nixpkgs.nixlore.dev>
In-Reply-To: <295587@nixpkgs.nixlore.dev>
References: <295587@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/295587#issuecomment-1995336885
X-GitHub-Login: AndersonTorres
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> I think with a little patience you'll see forks like Suyu in nixpkgs soon. In the mean time users still have plenty of ways to run Yuzu.

In the worst case, it would be an argument for keeping it at Unstable until the next cycle or next merging with Staging.
"Oh I have fond memories" is not a reason to keep the code until the end of times - as it is clearly the intention of OP (_oh only then I'd maybe start to thinking about the possibility of a well-studied and well-argued and well-embased grace period for removal..._).

> Sure. If yuzu should actually break because of a deeply incompatible dep upgrade in a year or so, you can remove it.
> (Not without asking its maintainers to make it compatible with reasonable notice beforehand of course.)

Like, huh, the dreadful Python 2?
Like, huh, that thread from 2022 about removing unmaintained software? https://github.com/NixOS/nixpkgs/pull/157959



> Why would we not patch security bugs when they're discovered?

Tell this to those who marked Python2 as insecure.

> Also, should that happen, the appropriate action would still not be immediate removal but simply marking the package as insecure.

Maybe it's time to implement https://github.com/NixOS/rfcs/pull/127...  

> ...us? We're a distro. We make software compatible with the rest of the package set. That's our job. We patch software all the time.

1. Up to which point updating patches does not become acting like an upstream maintainer?
   1. worse, keeping patches for a dead upstream based on a cached copy without any clue from original source history...
      1. yes I know about full backups of this code
1. We are not the only package manager in this planet. Keeping an inside fork fork of a software otherwise not related to the main activity of Nixpkgs defats its purpose.
    What if AUR wants to package Yuzu? They should rely on our caches and patches?

    The software we keep is called Nixpkgs, not Nixpkgs-and-what-is-on-Hydra-cache.

> It's quite common to have to patch around Nixpkgs-specific issues.

1. There is a huge difference between patching a software to make it run on NixOS because of our particular concerns (like, say, reproducibility), and patching a software to keeping it up-to-date.
1. We regularly offer general-purpose patches to upstream projects. We did it less than a week ago with [Jasper](https://github.com/NixOS/nixpkgs/pull/294994). 
1. Keeping such general-purpose patches around the code is not what we usually do in Nixpkgs. Indeed we `fetchpatch` - we literally fetch patches! - from various external sources.

> You cannot use graphical applications from revisions other than your system revision without terrible hacks.

Nonetheless, you suggest us the Nixpkgs ecosystem keep it indefinitely.
You give an argument for preservation with one hand, then you give an argument against preservation with the other hand.

> Then and only then would yuzu become a minor burden.

Minor burden? Are you seriously saying that keeping a C++ project that tries to emulate a computer system via a truckload of reverse engineering is "a minor burden"?

> If a known secuirty issue isn't fixed for months or years, only then I'd start thinking about removal.

What else? Maybe Pentagon being invaded because of this security bug will make you start to thinking about maybe re-reverting this PR?

> I have yet to see a good argument for how this "cleaning up" is going to help anyone.

"Not caring about code that the upstream is gone" helps a lot.

> Actually dead code that does not build anymore, where the package has no responsive maintainers and/or causes a concrete issue, yeah remove that shit.

Please decide your course of action!

With one hand, you argue about not keeping the package at its first miscompilation, while with the other hand you suggest to keep patching it indefinitely?

> Code that still works (I just built it), has maintainers

It does not have (upstream) maintainers. Have you read the news?

> Alternatively, I might just take a mirror and call it a day as then there'd be no technical issue anymore.

Your purpose, from what you wrote, is not merely reverting a premature PR, but keeping yuzu (citra? who cares?) forever.

> I don't cut my arm off to go skiing because I could potentially break it when I fall. That makes no sense at all.

Well, Angelina Jolie did precisely that with her breasts because of a relative that died of cancer...
