From: "tie" <tie@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] stdenv: add applyPatches and support patch directories
Date: Mon, 19 Aug 2024 06:32:00 +0000
Message-ID: <335579.c2295768157@nixpkgs.nixlore.dev>
In-Reply-To: <335579@nixpkgs.nixlore.dev>
References: <335579@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/335579#issuecomment-2295768157
X-GitHub-Login: tie
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

>On the other hand, as a reviewer, I don't like how it's harder to validate which patches get applied. I like that I can be assured that adding a patch means I get a cue in the .nix file.

An existing patch file can be updated to add more changes without updating package’s `.nix` file, similar to adding a file in a directory. With patch set directories, Nix files don’t contain a complete list of patch files, but I don’t think a full list of patch files under `patches` attribute is useful without actual patch contents and context (and thus encourages duplication between patch message and comments above patch paths).

Patch directories are useful for managing patches using tools like `git` (`am`, `format-patch`) and [quilt](https://savannah.nongnu.org/projects/quilt). Unless `series` file exists, I think it’s easier to validate which patches are applied: _all_ patches in a directory (with `.patch` extension, optionally compressed). E.g. I’ve seen packages that had unused .patch files that were not removed after version updates like https://github.com/NixOS/nixpkgs/commit/5bf99d06948c6e6dc7de7dff3d7518d207f442e0.

Also, this is useful for applying patch sets from other derivations, e.g. using fetchurl from Debian (that uses `series` file from quilt, see https://wiki.debian.org/debian/patches and https://wiki.debian.org/UsingQuilt, example: https://salsa.debian.org/debian/bash/-/blob/6a0146056618a32be35ba89e1b092eda2f2fa749/debian/patches/series). This use case currently requires either IFD and custom patch phase.

That is, for simple one-off patches in Nixpkgs, I’d expect maintainers to continue adding individual patch file paths to the `patches` argument, but I think directories make it easier to manage larger sets of patches that are required for some projects and allow using patch management tools.
