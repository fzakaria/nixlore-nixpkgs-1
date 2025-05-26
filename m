From: "Ericson2314" <Ericson2314@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] pkgs/top-level/all-packages.nix: add cc & ccChooser
Date: Mon, 26 May 2025 20:08:14 +0000
Message-ID: <409851.c2910562743@nixpkgs.nixlore.dev>
In-Reply-To: <409851@nixpkgs.nixlore.dev>
References: <409851@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/409851#issuecomment-2910562743
X-GitHub-Login: Ericson2314
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

https://github.com/NixOS/nixpkgs/pull/21268/files#diff-7f30042ab97e5e7b73fd0e1f2fc383f9d373f70f48e4fa52e9e348eb7db9e2fe this is not quite the same, but basically I was thinking that each bootstrapping could be not a single package set, but a pair of package sets:

1. *Choosing* tools/libraries from the previous stage, and applying wrappers to put them all together
2. The packages built with those wrappers

The ideal goal would be for every proper package set (2) to be target-agnostic, and the only target-specific bits would be the wrappers that are in (1). At that point, we could get rid of `stdenv.targetPlatform`, since for (1) we are operating from the perspective of the "next" package set and can use `stdenv.{build,host}Platform` (which would be the host and target platforms of the wrappers themselves.

We won't get there quite a way, so we will have to keep `stdenv.targetPlatform` around for GCC and other single-target compilers, but we should be using it as little as possible. For things which are multi-target, (1) should be the only time targets are chosen.

If we do this, I believe your idea of making more cross stdenvs boils down to making a bunch of (1) on top of the last stage without a corresponding (2). That might be possible, though building libraries without a full (2) is a challenge.

As a practical matter, we might call (1) a `__tools` `makeScope` / sub-package set within the main stage for now, with the obscure name making clear that these are things with morally belong in the previous stage. `splicedPackages` would have to be updated so `__tools` is properly spliced (e.g. `pkgsHostTarget.__tools` overrides `pkgsBuildHost` for `depsBuildHost`).
