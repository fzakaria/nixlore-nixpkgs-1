From: "AndersonTorres" <AndersonTorres@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] flutter: move build-support/flutter to flutter directory
Date: Tue, 06 Aug 2024 03:57:39 +0000
Message-ID: <332623.c2270333949@nixpkgs.nixlore.dev>
In-Reply-To: <332623@nixpkgs.nixlore.dev>
References: <332623@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/332623#issuecomment-2270333949
X-GitHub-Login: AndersonTorres
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> What's the reasoning behind?

Mucho texto:

RFC 140 promotes self-contained package directories and strongly discourages files scattered along the filesystem.
Indeed it explicitly prohibits a by-name package to refer to file paths outside its own directory.

Things like `../../../../pkgs/. . .` are not allowed in this new framework.
(By the way, weren't you never trapped by counting how many superdirectories you should navigate in order to reach such files?)

Further, with the advent of both RFCs 140 and 146, the classification-based package hierarchy is deprecated and should be phased out.

Further, and more to the point here, no other files in the whole Nixpkgs call `../../../build-support/flutter` except `pkgs/development/compilers/flutter/default.nix`.
This is just a one-line diff, way easier to understand when compared to the same thing that happened with vim and emacs ecosystems.

> Yeah and if we do this, will rust and other languages/frameworks be moved out of build-support?

Well, why not?
Supposing this is doable, why not?

It is way cleaner and easier to reason about an ecosystem/framework knowing that all its relevant files are concentrated in a single directory tree rather than scattered among a wild, obsolete directory hierarchy.

Further, there are some precedents for this approach (yeah, all mine, it is a bit biased I know):

- https://github.com/NixOS/nixpkgs/pull/123859
  - Especially https://github.com/NixOS/nixpkgs/pull/123859/commits/70a5cbc2987b61e2c964c3390cffcedf394de1ad
- https://github.com/NixOS/nixpkgs/pull/160336
- https://github.com/NixOS/rfcs/pull/140 :)
- https://github.com/NixOS/nixpkgs/pull/315949
- https://github.com/NixOS/nixpkgs/pull/316764
- https://github.com/NixOS/nixpkgs/pull/327960
