From: "eryngion" <eryngion@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/26] qt5: cross compile with a clean separation of build and host binaries
Date: Fri, 01 Dec 2023 23:48:27 +0000
Message-ID: <267311.c1836931828@nixpkgs.nixlore.dev>
In-Reply-To: <267311@nixpkgs.nixlore.dev>
References: <267311@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/267311#issuecomment-1836931828
X-GitHub-Login: eryngion
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Hey I'm very in favor of this in principle

Good to hear this. I probably wouldn't have started this endeavor without your patches.

> it needs buy-in from the QT maintainers

Yeah, I'm aware of the general plans to get Nix packages closer to mainline QT way of doing things, and expect that there will be a discussion about these changes, and maybe not everything will get merged.

> the native builds would need separation too

It sounds like we have different understandings of separation here. The only change in the structure of user-facing binary packages/outputs that I needed so far is the separate `qtbase.qmake` output. It will be symlinked from `qtbase.dev` for backward compatibility [1]. And the need for that mostly arises from the self-imposed limitation of installing only one `qtbase.dev` at a time (which I still think could be a good thing).

At the build time we already partially rely on finding binaries in PATH ([`qtPrepareTool` stuff in `0003-qtbase-mkspecs.patch`](https://github.com/NixOS/nixpkgs/blob/ea2ee49a5af251ae6e3a15f545e3879cc7ac41f1/pkgs/development/libraries/qt-5/5.15/qtbase.patch.d/0003-qtbase-mkspecs.patch#L390-L404)), and for the most part I'm just introducing the same approach (a very Nixy alternative to the single `QT_HOST_BINS` directory) to a few more places. Which means that
a) it should mostly just work for the native builds (for now)
b) even without my changes a sizeable part of packages depending on, for example, `qtdeclarative` will fail to build natively the moment you set `strictDeps = true` for them. Including some of the modules of qt5. Which, I imagine, may be one of the scenarios you're expecting here.

> There's already way too much divergence between the cross and native build paths.

If we want to introduce `strictDeps` to native builds at some point in the future, then it's the native build path who should move somewhat closer to the cross. Although I certainly can imagine simpler ways of doing that :)

> I don't think you can really expect to swap cross-built and native-built packages in nixpkgs. It might work by accident but if so it's going to break randomly...

Well, in my limited experience with native deps in cross environment most packages actually "just work". QT seems to be a significant pain point in that regard and in my opinion should support that use case even if some other smaller packages don't do that. Some people seem to [go to great lengths](https://discourse.nixos.org/t/splitbuildinstall-split-buildphase-and-installphase-for-large-packages/15874) just to avoid building qtbase one more time :)

> In the long run we need `ca-derivations` in order to make that work.

So far I see aforementioned `propagatedNativeBuildInputs` and `patchShebangs` as major hurdles on Nix part here, the latter probably even being in conflict with `strictDeps` logic. But yeah, `ca-derivations` could play a role too.


[1] Yes, there are few packages out there that do things like `QMAKE=${qtbase.dev}/bin/qmake` and my changes will break the newly-acquired cross-compilation ability for them, if it works at all, but the native builds should be just fine. Seems like an easy fix in end-user packages.
