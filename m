From: "natsukium" <natsukium@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] python3.pkgs.buildPythonPackage: Separate runtime & build time dependencies
Date: Tue, 25 Jun 2024 02:47:18 +0000
Message-ID: <271597.c2187849983@nixpkgs.nixlore.dev>
In-Reply-To: <271597@nixpkgs.nixlore.dev>
References: <271597@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/271597#issuecomment-2187849983
X-GitHub-Login: natsukium
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> or the benefit from this is really so great as to outweigh the increased load it puts on first-time packagers.

Yes, this change would significantly benefit nixpkgs.
It is described in several issues and PRs linked to this PR.

Adding Python modules to the `nativeBuildInputs`, `buildInputs`, `propagatedBuildInputs`, and `nativeCheckInputs` that are commonly used in current nixpkgs has caused problems for years.
To solve this, we decided to introduce new parameters to handle inputs for Python.

We did not change `nativeBuildInputs -> build-system` and `propagatedBuildInputs -> dependencies` just to follow standard Python naming.
We introduced the new concepts and referenced PEP518/621 for the names.
Honestly, I still don't care about parameter names, but I think it's a good decision to follow them now that Python packaging is converging to PEP517/518/621, unlike a few years ago.

You will also encounter these concepts when using `hook` with `mkDerivation`.

I've packaged and maintained hundreds of packages, but I still can't work in an unfamiliar category without reading the manual (or the source code) though.
