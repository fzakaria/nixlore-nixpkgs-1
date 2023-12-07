From: "ghost" <ghost@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: single entry point for test runners (ofborg, hydra, github actions, etc)
Date: Thu, 07 Dec 2023 02:36:18 +0000
Message-ID: <272591@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/272591
X-GitHub-Login: ghost
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Currently we have been adding extra entry points for test runners in a very haphazard way.

Worse, we've been adding them in multiple repositories, which means that adding a new class of tests requires synchronizing with a different repository that has its own (usually smaller and therefore less-responsive) committer group.

As an example, here is the out-of-repo list of test suite entrypoints in nixpkgs that is hardwired into ofborg:

- https://github.com/nixos/ofborg

Adding a new test that doesn't obviously belong in any of these existing locations is an enormous pain.

We should create a single entry point into nixpkgs for test runners.  It should not be specific to any particular type of infrastructure (i.e. ofborg, github runners, etc).  Essentially it should just be a shell script which is invoked in an environment which has `nix.stable` in its `$PATH` and the to-be-tested `nixpkgs` checkout as its current working directory.  That script, which is part of nixpkgs, should be responsible for "fanning out" to all the different tests in all the different places where we keep them.

A rough (but problematic) sketch of a solution was included in one of the later versions of

- https://github.com/NixOS/nixpkgs/pull/269356

See also the useful but not yet implemented feedback [here](https://github.com/NixOS/nixpkgs/pull/269356#pullrequestreview-1763365595).  Ultimately that sketch was pushing the scope of #269356 way too much.  We should still do something like it, but as a standalone PR.

---
GitHub: https://github.com/NixOS/nixpkgs/issues/272591
