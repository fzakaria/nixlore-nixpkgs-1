From: "06kellyjac" <06kellyjac@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: unrar: licensing issue on redistribution
Date: Tue, 24 Jun 2025 14:16:33 +0000
Message-ID: <419272.c3000693570@nixpkgs.nixlore.dev>
In-Reply-To: <419272@nixpkgs.nixlore.dev>
References: <419272@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/419272#issuecomment-3000693570
X-GitHub-Login: 06kellyjac
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Firstly I'm glad you've reached out to ask the WinRAR team for clarification. I'm also very appreciative with how well they've structured their responses and how quickly they've responded. Also their understanding/flexibility in point 1 of your 2nd response is nice.

*disclaimer:* not a lawyer

My problem is still around the "at installation" part in section 5. And probably more so with removal of files for disagreement in section 6.

A basic reading would be ok, if it's in `/opt/unrar/bin` or `/usr/local/bin` etc but how does that differ to having it in a directory off the `PATH`?

If I have `/im_totally_just_storing_for_distribution/unrar/bin/unrar` on my machine is it installed or not? I can simply just run `/im_totally_just_storing_for_distribution/unrar/bin/unrar` with no issues. Maybe you can consider the point at which I execute unrar as important but just running unrar without moving it isn't itself, in my estimation, the action of installing.

This is also very important to nixos because in many cases you don't have "unrar" installed in a traditional unix/linux FHS sense. If I have installed `package-a` which has a wrapper prepending `PATH` pointing to `/nix/store/xyz-unrar-x.x.x/bin/`. It's not in my system `PATH`, it's not in the usual places software is installed, but it is explicitly required and used by software I've "installed".

There's the case of making unrar available for compilation during a build, maybe that doesn't count as installation because the source is just on the machine and pointed to at build time.

There's the case of unrar being referenced and executed during a build. If I'm building `package-b` and it executes `unrar` to unpack something does that not count as installation because it was only in the context of the build?
This'd fit point "2. On Use in CI Systems and Implicit License Acceptance".

With section 6, lets say I've not installed unrar, maybe I only even have source files in a tar gz or a NAR, but I also completely and explicitly disagree with the unrar terms. Even if I don't trigger section 5 or some other section, I don't see how I'm protected from section 6. Surely just by disagreeing with the terms you're required by section 6 to never have any unrar source files on your machine.
If section 6 specified that it was post acceptance or post implicit acceptance after installation/execution it wouldn't be a problem but it's a stand-alone term IMO.
Even if the WinRAR team send an email explaining that's not how they view it IDK if that alone is enough if this did go to a court. (I'm aware many software licensing issues are purely discussed at a theoretical level and don't typically get tested in court)

---

For me this boils down to: does the license `unfreeRedistributable` currently block the execution of unrar without `nixpkgs.config.unrar.acceptLicense`? If it doesn't we should not use `unfreeRedistributable` because that means the hydra machines are all implicitly agreed. Anyone doing source rebuilds of software executing unrar is implicitly agreed.

If we do block execution until the license is explicitly accepted, *maybe* we can use `unfreeRedistributable` but I still think the whole angle of installation and implicit acceptance and the entirety of section 6 is very dangerous and a lot of pain for little reward IMO.
& IDK how setting a different value in `nixpkgs.config.unrar.acceptLicense` of hydra builds vs the default of `nixpkgs` itself would work for cache hits or misses.

Edit:

Hmm. It looks like `unfreeRedistributable` isn't built on hydra anyway? I'm curious what the point of the distinction is. Is it just a useful bit of data to filter on when populating caches generally?
