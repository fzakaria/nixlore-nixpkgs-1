From: "emilazy" <emilazy@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Build failure: cdemu
Date: Sun, 12 Jan 2025 18:07:01 +0000
Message-ID: <342530.c2585853977@nixpkgs.nixlore.dev>
In-Reply-To: <342530@nixpkgs.nixlore.dev>
References: <342530@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/342530#issuecomment-2585853977
X-GitHub-Login: emilazy
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> I don't know what I'm supposed to learn from being slammed for self-merging a trivial fix to a package where I've been creator and sole maintainer for years, in a PR that was **already approved by another member**, while the person who has called for my head most vocally seems to be able to [use](https://github.com/NixOS/nixpkgs/pull/370612) [`master`](https://github.com/NixOS/nixpkgs/pull/371281) [as](https://github.com/NixOS/nixpkgs/pull/371539) [their](https://github.com/NixOS/nixpkgs/pull/371545) [personal](https://github.com/NixOS/nixpkgs/pull/350292) [scratch](https://github.com/NixOS/nixpkgs/pull/368623) [pad](https://github.com/NixOS/nixpkgs/pull/348024) with impunity.

Hi, since you’re continuing to attack me I thought I should address this:

* https://github.com/NixOS/nixpkgs/pull/370612 was reviewed by two people and approved by a committer. I also checked it with trofi before posting it.

* https://github.com/NixOS/nixpkgs/pull/371281 was merged to `staging`, not `master`, and was split out of https://github.com/NixOS/nixpkgs/pull/370995 where it had already been looked at by multiple people and the build verified as part of coordinated macOS < 11 clean‐up. Given how `staging` works, there was no risk of a regression hitting `master` without being built on `staging-next` first.

* https://github.com/NixOS/nixpkgs/pull/371539 and https://github.com/NixOS/nixpkgs/pull/371545 were merged into `staging-next`, not `master`. They fixed an urgent issue that prevented the Darwin `stdenv` being built at the start of the current `staging-next` cycle, as [reported by vcunat](https://github.com/NixOS/nixpkgs/pull/371501#issuecomment-2573780462). As with much activity in the `staging` cycle, the review and testing were coordinated [on Matrix](https://matrix.to/#/!UNVBThoJtlIiVwiDjU:nixos.org/$o8QMqMRawgmOyy0HxLzglPrWdjQjNisXnuLDGzEB97I?via=nixos.org&via=matrix.org&via=tchncs.de), not on GitHub.

* https://github.com/NixOS/nixpkgs/pull/350292 reverted a PR (by someone else) that I merged, to fix an eval issue. The problem and the revert were discussed on Matrix at the time. Taking responsibility for a PR you chose to merge and reverting immediately when it becomes clear it caused regressions is the responsible thing to do; to immediately revert a PR you merged does not require review since the state before the PR to be merged was already reviewed by definition, and it prevented CI from failing on unrelated PRs, a problem that delaying would have made worse. Yes, my original merge was premature given that regression, and I regret it and apologized at the time; nobody’s perfect, but I do try to learn from my mistakes. In my partial defence, this was back when ofborg eval was exceedingly slow to complete.

* https://github.com/NixOS/nixpkgs/pull/368623 was merged into `staging` as a revert of my ow nPR https://github.com/NixOS/nixpkgs/pull/368576, which was required to fix https://github.com/NixOS/nixpkgs/issues/368501 on `master`. The PR to `master` was reviewed and confirmed to fix the issue, and explicitly included a comment that it was a temporary fix to be reverted for the next `staging` cycle (as the proper fix for the LLVM 19 issue was already in `staging`), which I then did immediately so as to not forget it. This is standard procedure.

* https://github.com/NixOS/nixpkgs/pull/348024 was a follow‐up to https://github.com/NixOS/nixpkgs/pull/346043 to re‐enable a previously‐broken test that it fixed. I checked with mweinelt, the person who originally disabled it, on Matrix, and was told that a revert was fine if the test passes now, which it does. (Since it’s only a `passthru` test, it also caused no rebuilds and there is no way it could have broken the package – but I still checked before reverting.)

In summary, only two of the seven PRs you linked were merged into `master`, and not a single one of the non‐self‐reverts were merged without getting review. I appreciate that you may not understand the processes involved in the `staging` cycle – many don’t – but that’s no excuse for this attack. I would like you to retract your inaccurate claims and apologize for this and for when you responded to me with [“you know what I want to tell you to do with that statement, don't you?”](https://github.com/NixOS/nixpkgs/pull/342549#issuecomment-2359369663) right after being warned about your behaviour by the moderation team. (To be honest, I’m a little surprised that didn’t lead to any action from them at the time.)

I assume you have developed this fixation on me because I spoke out against your problematic behaviour on a couple of occasions. (I also spoke out at the same times about the problematic behaviour of other participants in those exchanges, like dotlambda and AndersonTorres.) But your focus on me is misplaced; I have heard from multiple others who have found your behaviour highly objectionable but didn’t feel like getting into a fight with you. I can’t really blame them given the ongoing reaction it has provoked. After your posts here and elsewhere I have to wonder what your intent in requesting my review on https://github.com/NixOS/nixpkgs/pull/367275 was.

Unfortunately I do not get the impression you are going to be able to participate in Nixpkgs without attacking people like this, so I feel my previous attempts at mediation have been somewhat of a waste and I won’t attempt to do so further. I do, however, think I am owed several apologies.
