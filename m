From: "hraban" <hraban@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] emacs: add mailutils support
Date: Tue, 26 Mar 2024 17:20:55 +0000
Message-ID: <291209.c2021041440@nixpkgs.nixlore.dev>
In-Reply-To: <291209@nixpkgs.nixlore.dev>
References: <291209@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/291209#issuecomment-2021041440
X-GitHub-Login: hraban
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> > actually start using this in existing systems, this doesn't really work
> 
> I personally use flake so it is trivial to use a [forked nixpkgs](https://github.com/linj-fork/nixpkgs/tree/nixos-unstable-patched) to apply some PRs to my system.
> 
> Not sure what you mean by "forward overlays" and "PR-based overlays" though.

Regular overlays. I also use flakes but I don't want to cherry-pick changes from a PR on my own branch, I just want to use the PR itself. Cherry-picking changes and manually keeping branches up-to-date is _distinctly_ different from the regular flow.

In the end they would both use overlays, and where they come from (flakes / fetchtarball etc) is irrelevant. I just don't want to mess with git and cherry-pick--that gets old fast.

E.g. in this case: I want to "reapply" the original call to `callPackage` that builds emacs, but from my own pkgs's `callPackage`. So instead of explicitly overriding certain arguments (which is `.override`), I want to do something more like.. `mypkgs.callPackage.inherit newpkgs.emacs29`, or `newpkgs.emacs29.overrideFrom mypkgs`, or whatever the syntax would be.

Anyway it's clear from this conversation that this functionality doesn't exist :P Thanks though!
