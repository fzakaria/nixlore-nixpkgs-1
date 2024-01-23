From: "SomeoneSerge" <SomeoneSerge@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: python3packages.openai-triton-no-cuda not importable
Date: Tue, 23 Jan 2024 18:18:17 +0000
Message-ID: <283235.c1906650374@nixpkgs.nixlore.dev>
In-Reply-To: <283235@nixpkgs.nixlore.dev>
References: <283235@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/283235#issuecomment-1906650374
X-GitHub-Login: SomeoneSerge
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> 
> - channels(philipp): `"nixos-23.05"`
> - channels(root): `"nixos-23.11"`

Actually, can you check if `openai-triton` from `master` or `nixpkgs-unstable` works for you?

RE: optional ptxas patch

You can find references to the previous discussions by following https://github.com/NixOS/nixpkgs/pull/272364#discussion_r1428465241

> My approach would be to fork both triton and nixpkgs, push changes to my triton fork, adapt the reference in nixpkgs locally, calculate the sha256sum and then build with nix-build -A python3Packages.openai-triton

I guess, clone triton, work out and commit the patches, then use something like `git format-patch origin/master HEAD`. These patches you can check in in the nixpkgs repo and add to `openai-triton`'s `patches`. If you change any of the "fixed-output derivations" (`fetcurl`, `fetchpatch`, `fetchFromGitHub`) you have to update the hashes. You can start by putting an empty one (`hash = ""` or `hash = lib.fakeHash` iirc), running the build, and copying the observed hash
