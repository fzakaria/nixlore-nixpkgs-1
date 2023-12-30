From: "AndersonTorres" <AndersonTorres@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] resorter: init at 1.0.0
Date: Sat, 30 Dec 2023 23:10:52 +0000
Message-ID: <276569.rc1438743536@nixpkgs.nixlore.dev>
In-Reply-To: <276569.rc1438297089@nixpkgs.nixlore.dev>
References: <276569@nixpkgs.nixlore.dev> <276569.rc1438297089@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/276569#discussion_r1438743536
X-GitHub-Login: AndersonTorres
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/misc/resorter/resorter.r b/pkgs/tools/misc/resorter/resorter.r
> @@ -0,0 +1,139 @@
> +#!/usr/bin/Rscript

> We could instead use [this fork](https://github.com/hiAndrewQuinn/resorter) which is uploaded to GitHub,

Use it, then.

> but I believe it's needlessly complex considering that the tool is unlikely to ever be updated, 

We have pieces of software with decades of existence in Nixpkgs. We never vendored them inside Nixpkgs just because the upstream never changed them.

> barring breaking changes to R.

Well, you have given a huge reason to not vendor this script.

Not only one but two: a Nixpkgs contributor should not be obliged to have previous knowledge of R language in order to contribute with Nixpkgs. Ideally only Nix and rudimentary Bash, maybe some sed&awk, are required to contribute.
What if some subtle bug or optimization is discovered? Should we the Nixpkgs team update this software, becoming the maintainers of an R script?

A third reason: Nixpkgs is not the only package manager in this world.
What if some Archlinux user likes this script and wants to package it at AUR?
Should them be forced to download the whole Nixpkgs just to extract a single file from it?

It would be better to create a GitHub account to share it with everyone - [ops, it was done already](https://github.com/hiAndrewQuinn/resorter)!

> ~100 LOC is also really not that large compared to say an NPM or Yarn lockfile.

Lockfiles are different beasts.

Yarn lockfiles are machine-generated; indeed they are not even intended to be read by human beings.
We generally include them on Nixpkgs because it is easier to update them instead of regenerating from scratch.
