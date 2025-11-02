From: "collares" <collares@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Sagemath: new meson build backend
Date: Sun, 02 Nov 2025 14:49:10 +0000
Message-ID: <405593.c3478019409@nixpkgs.nixlore.dev>
In-Reply-To: <405593@nixpkgs.nixlore.dev>
References: <405593@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/405593#issuecomment-3478019409
X-GitHub-Login: collares
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@tobiasdiez I have a few questions as a result of trying to build Sage 10.8.beta8:

1) My attempt printed the following two lines:
```
Program maxima found: YES (/nix/store/w3dcalbwm34q1g1i3bspg6z65m5qf99f-maxima-5.47.0/bin/maxima)
Downloading maxima source from https://sourceforge.net/projects/maxima/files/Maxima-source/5.47.0-source/maxima-5.47.0.tar.gz/download
```
Why is it downloading Maxima sources if it could find the binary? Nix builds are sandboxed and don't allow Internet access at build time (you have to specify everything you want from the Internet, along with the corresponding hashes, before the build starts).

2) More generally, it seems like the build backend tries to detect a bunch of binaries, such as `gap`, and the build fails early on if some of these binaries are not available. In principle this makes sense, but, in Nix, the only binaries available at build time are the ones which will be run at build time. `pyproject.toml` also has the `build-depends`/`host-depends` split, and we try to enforce it to ease cross-compilation. On the other hand, we always run the full Sage testsuite, so missing binaries would be detected at that stage, so it would be fine to skip detecting runtime dependencies. Is there a flag to do so?
