From: "Atemu" <Atemu@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] oneVPL for intel gpus
Date: Thu, 09 Nov 2023 06:03:14 +0000
Message-ID: <264621.c1803215659@nixpkgs.nixlore.dev>
In-Reply-To: <264621@nixpkgs.nixlore.dev>
References: <264621@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/264621#issuecomment-1803215659
X-GitHub-Login: Atemu
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> That's why I rebased to staging and changed the PR to target staging.

Rebasing onto staging is not necessary. As long as master's/unstable's commits are in staging, you can simply change the target. GitHub only shows commits/changes in a PR that do not yet exist in the target branch.

You really ought to check whether your base has made its way to staging yet though. It happens via automation but there might be hours of delay and there can always be merge conflicts blocking those automatic merges which was the case with my ffmpeg PR snafu.  
I usually base on nixos-unstable as it's exceptionally rare for days-old master aka. nixos-unstable to not be in staging but you should always double check when you target staging.

> I should rebase my commits (back) onto master but still target staging branch?

Yes but since your current base (staging) is further ahead than master, you will have to rebase a subset (your 4 commits) or else git will try to rebase the entirety of the staging cycle ontop of master and your 4 commits ontop of that whole mess.

> I'll read the contributing guide again with a closer eye so I don't screw up this PR also ;)

I don't think the contributing guide mentions this approach. IIRC it recommends the failsafe method where you don't have to worry about master being in staging and such but isn't optimal when it comes to minimising rebuilds for working/reviewing.

There isn't much magical to this approach if you know a little about how git's model works but I've noticed that git remains a mystery to most people ;)

> I'm struggling with nixpkgs-review.

Yeah, it's unintuitive.

> If I rebase to master then force push, I can use the `pr` mode, but then I risk blowing up the thread

Even if you rebase on top of master, `pr` mode would still merge the branch into its target and use that as the "your changes" point for comparison. To avoid that, you need the alternative mode I allured to. It compares your branch's HEAD with its merge base with the target branch instead, without merging your changes with the current revision of the target.

> so I think I want to stay with `rev` mode to test locally?

Sure.

> But it's not clear how to do what you are saying. Am I trying to do a 3-way compare of HEAD, HEAD~3 (because I have 4 commits), and master?

You rebase the subset (your 4 commits) onto master. I don't know how to do that on the CLI actually because I always use magit which offers a visual commit selection for this function.

I believe this is what you'd need to to: https://stackoverflow.com/a/34927492/6513193
