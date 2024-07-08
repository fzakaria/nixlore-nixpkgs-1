From: "Atemu" <Atemu@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Defining variables with default values in package arguments can lead to problems
Date: Mon, 08 Jul 2024 11:03:06 +0000
Message-ID: <309892.c2213697425@nixpkgs.nixlore.dev>
In-Reply-To: <309892@nixpkgs.nixlore.dev>
References: <309892@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/309892#issuecomment-2213697425
X-GitHub-Login: Atemu
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> if your goal is to be overridable, those can be overridden nicely with `overrideAttrs` (assuming `finalAttrs` pattern) without having to stuff them into package expression arguments.

I take issue with this. `overrideAttrs` is all but well-defined. It's like a screw driver vs. a scalpel. One is a rather imprecise high-level tool that provides standardised operation while the other is a precision tool for an entirely different purpose.

I converted ffmpeg to a new override API a while back where the source, version etc. are intentionally defined in the function parameters: https://github.com/NixOS/nixpkgs/pull/295691 (While doing so I also ran into the same issue @TomaSajt ran into.)  
This is necessary because the `with*`/`enable*` parameters have conditional defaults which depend on the `version` attr. Using `overrideAttrs` to override `version` did not change these parameters and caused annoying incompatibilities.

This method explicitly exposes the `src`/"`source`" as an input as part of the drv's API which allows you to transform any `ffmpeg` derivation into any other by merely adjusting inputs. Our ffmpeg variants are also defined through the same mechanism; setting overrides at callPackage site.

This has proven to work well and have some very nice properties. Therefore I'd like propose the exact opposite to @flokli: Reserve names that are likely to be part of package APIs such as `src`, `version`, `pname` or `hash` to not be used for package names. Obviously we shouldn't expose every `mkDerivation` arg in this way (that's what `overrideAttrs` is for) but things that can be considered as part of a package's "outside API" and that can very well include `version` or `src` in case of a generic drv IMHO.

> [Another idea](https://github.com/NixOS/nixpkgs/issues/204303#issuecomment-1403662186) that would also help remove splicing but requires extending the nix language:

This has been discussed in RFC 169.

> In a certain sense yes. @Atemu was working on a module system.

https://github.com/NixOS/nixpkgs/pull/312432

It's actually quite simple to implement and upgrade existing flags defined as drv override inputs to a module system interface.

IMHO it quite neatly solves this problem and one of the primary problems RFC 169 intends to resolve or at least removes quite a lot of limitations around it.

We will need to figure out a way to measure the performance impact of such a module system before we can apply it more broadly. This is quite tricky as we'd need to actually convert override flags to mini module systems in order to measure the impact of it being used more widely.

One idea I had on this would be to create an overlay which would generate a small module system for each package and force their eval by injecting their results via `overrideAttrs`. This would represent be the worst-case scenario where each package has configurable parameters which obviously won't be the case but should show potential non-linear scaling.
