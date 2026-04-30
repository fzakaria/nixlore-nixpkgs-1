From: "lschuermann" <lschuermann@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] zfs: build pyzfs Python module
Date: Thu, 30 Apr 2026 13:34:33 +0000
Message-ID: <293135.c4352900871@nixpkgs.nixlore.dev>
In-Reply-To: <293135@nixpkgs.nixlore.dev>
References: <293135@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/293135#issuecomment-4352900871
X-GitHub-Login: lschuermann
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@adamcstephens I don't disagree with that, but I don't think I have the time or energy to invest in any significant transformations of the package.

> Does this need to match the exact version of zfs that is running on the system?

I believe that is true, yes.

> - Don't use the zfs package at all. Re-declare the src in a python package just for pyzfs. If version mismatches are ok, this is maybe the best option.
> - Embed a standalone python package inside the zfs package, maybe in passthru.pyzfs or something. It can then be a buildPythonPackage but can be passed the src, etc.

I don't think that either of those will be easy to accomplish in a clean way, because `pyzfs` is effectively a build artifact of the regular ZFS autotools-based build toolchain.

The only possible way that I think we can somewhat easily make this a more idiomatic Python package is by taking the output from the ZFS derivation and removing all non-Python elements from it. That's effectively what we'd have to do for a dedicated `pyzfs` derivation anyways, and it would not be sustainable to duplicate all of the ZFS build steps between those two packages.

But, skimming over other `toPythonModule` packages, I think this PR is not introducing a new paradigm. Other packages seems to be in a similar situation, and effectively do the same thing that this package is confusing.

Can you give me some concrete guidance on how to proceed? As I'm fairly stretched on time, I don't want to sink hours into something that will ultimately be unmergeable.
