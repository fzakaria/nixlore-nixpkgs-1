From: "ElvishJerricco" <ElvishJerricco@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/26] nixos/auto-upgrade: introduce the concept of desync, for often-failing packages
Date: Sun, 25 May 2025 17:03:56 +0000
Message-ID: <385143.r2866889998@nixpkgs.nixlore.dev>
In-Reply-To: <385143@nixpkgs.nixlore.dev>
References: <385143@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/385143#pullrequestreview-2866889998
X-GitHub-Login: ElvishJerricco
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> I guess you're annoyed at the stage this reached, but even if you saw this just now, it's been open for now 4 months and I literally pinged on at least 5 different days the nixos matrix channel. I'm not sure what I could have done more to help you notice it.

It's my fault for not seeing it before. I am not annoyed that the PR has reached a late stage. I am concerned that we will merge something I think shouldn't be merged. I am truly sorry that you have spent a large amount of time working on this PR when I should have commented much sooner. That's my bad, but we can't fall into the sunk cost fallacy here. That it has received much work does not necessitate its merge.

---

> > The commit history in this PR needs some work.
>
> I disagree: rebasing now would make life pointlessly hard for people who have already reviewed and only want to check the diff since their review. I'll just squash-and-merge when landing. See the rustc project guidelines for details on the rationale.

This is not the rustc project. Now, to be fair, I don't think nixpkgs has a policy on how to merge, and we don't need to get into the arguments of squashes vs merges. But it is an overwhelming convention in nixpkgs that merge commits are used, retaining the merged branch's history. When rebasing on master or unstable, there shouldn't be any noteworthy changes to review. Or rather, if there are, they'll be just as hidden by merging in master as they would be by rebasing.

Furthermore, there are parts of this PR that probably *shouldn't* be one commit. Such as factoring out the `overlayType` type (in general, `/lib` changes should be self-contained commits). I think it's best to create the smallest form of the feature in one commit and add features to it in more commits. e.g. The `overlays` feature could be a separate commit.

If it's decided that this PR will be one big squash commit, then I guess these points will be moot. But I don't think it should be that way and I think most other nixpkgs committers agree with me. And in that case the branch history needs to be clean.

---

> Desyncs don't add any more impurity than was already present in the autoUpgrade module: the desync state is recorded in automatically-managed files, just like the channel version is recorded in automatically-managed files.

It is still *more* state and *more* impurity. Being of the same kind doesn't make it zero. And it's not exactly of the same kind anyway. These are not listed in `nix-channel --list`, for instance. You don't manage them with the same mechanism or knowledge.

> But here we're speaking of the auto-uograde module, that's probably enabled on as many deployments as it's disabled on.

Even if that's correct, which I doubt, I think the desync concept would be a small niche within that subset.

> > The first time a package breaks, you have to rollback your channel, add the desync, and then attempt the upgrade again.
>
> One thought I had was to introduce a script that'd automatically walk back the previous channel versions until it finds one that builds fine, and would use it. It's the way I've been doing manually, but I ended up deciding against it, to avoid even more complexity. Would such a tool make this PR more palatable to you?

Well, no, and that's part of the point. The machinery required to solve that problem is not worth having the problem solved IMO.

---

All in all, I think we have a couple fundamental issues to decide on somehow before this can be allowed to merge.

1. The squash merge thing.
2. Should this be in nixpkgs at all?

These questions can't be answered by editing code. We'll need to come to a consensus before this can be merged.
