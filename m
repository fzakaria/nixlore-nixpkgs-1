From: "JohnRTitor" <JohnRTitor@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] linux_xanmod, linux_xanmod_latest: 2025-05-03
Date: Tue, 06 May 2025 13:22:00 +0000
Message-ID: <401828.c2854567532@nixpkgs.nixlore.dev>
In-Reply-To: <401828@nixpkgs.nixlore.dev>
References: <401828@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/401828#issuecomment-2854567532
X-GitHub-Login: JohnRTitor
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> it takes to merge a xanmod update to less than 72H

Just ping me/some commiter, I'll check when I can. 

> is our biggest bottleneck really just needing someone with merge access or is there more to it?

The bottleneck is that, it's a kernel that takes half an hour to build (atleast on my systems). As commiters we cannot just blindly merge PRs without building/testing it first. So I usually run a nixpkgs-review on GHA or build locally if I have the time. 

As for testing, for these kind of simple PRs from trusted maintainers, I merge without running the kernel/testing on my system as I will assume you have tested it yourself, unless stated otherwise. 

This whole process usually becomes a lot quick if atleast one of the package maintainers have merge access, as one can open a PR, another reviews, approves and merges. (ie, Chromium and Nix package maintainers on Nixpkgs follow this pattern)

I think the main issue for now is, we don't have a lot of commiters (people with merge access), and we get a lot of incoming PRs. Any reputed and experienced Nixpkgs maintainer can and are encouraged apply for commit access on https://github.com/NixOS/nixpkgs-committers/issues/50.

People like @Mic92 and nix-community maintainers have tried to let maintainers without write access, merge package updates that are opened by ryantm bot. This is currently possible through @NixOS/nixpkgs-merge-bot.

I think its scope could be expanded a bit as well, like having an entry (for module paths, or package paths) in CI/owners, should let one merge and updates/PRs to that section using the bot.
