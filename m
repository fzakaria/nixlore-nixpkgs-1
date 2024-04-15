From: "the-furry-hubofeverything" <the-furry-hubofeverything@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] blender: Switch to fetching source git instead of source tarball
Date: Mon, 15 Apr 2024 07:28:21 +0000
Message-ID: <304116.c2055844579@nixpkgs.nixlore.dev>
In-Reply-To: <304116@nixpkgs.nixlore.dev>
References: <304116@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/304116#issuecomment-2055844579
X-GitHub-Login: the-furry-hubofeverything
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

>There are more files than just `scripts/addons` absent in release tarball vs. Git. Most are irrelevant, but some are important. Notably `release/datafiles/assets` (from blender-assets repo). We at least need those to be viable.

Turns out they are using submodules and LFS for assets, lib, and tests ([blender commit](https://projects.blender.org/blender/blender/commit/3dc832a90415635c8387ba641d7722a9fd1e236c), [arch issue](https://gitlab.archlinux.org/archlinux/packaging/packages/blender/-/issues/15))

As fetchLFS isn't implemented on `fetchFromGithub` (and therefore `fetchFromGitea`), I'll change the implementation to `fetchgit`.

> Finally, Blender’s (tarball) build process is quite complex, and I worry about missing something in the future. To be clear: this isn’t me saying “this is a bad idea”, but rather: I’m not totally sure which direction is better.

To be honest, I don't either, so I asked on the matrix server. ﻿nevivurn made a good point that if the release servers ever go down, it's easier to get the git repo rather than the specific tarball.
