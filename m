From: "emilazy" <emilazy@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] chromaprint: add patch for FFmpeg 7
Date: Sun, 04 Aug 2024 17:03:24 +0000
Message-ID: <331795.c2267606872@nixpkgs.nixlore.dev>
In-Reply-To: <331795@nixpkgs.nixlore.dev>
References: <331795@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/331795#issuecomment-2267606872
X-GitHub-Login: emilazy
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I don’t find any of your arguments convincing.

> It implies two things:
> 
> 1. Hey, we find a bug! Report CMake upstream!

Yes, it’s not unreasonable to support such bugs to upstream users of CMake. As you said, CMake is intended to be backend‐agnostic; the few things that can cause Ninja builds to not work correctly are caused by incorrect CMake files.

The vast majority of CMake packages work just fine, and build faster, with Ninja. Opting out for the few that don’t would be better than the status quo, and as simple as `cmakeFlags = [ "-G" "Unix Makefiles" ];`. The same mechanism would also work for the unlikely case where someone wants (and manages) to get Visual Studio running inside a Nix derivation, just as they would have to now with the pre‐existing Make default.

> 2. It is yet another reason to not impose a default backend for CMake, the same way we never imposed it over Meson.

The situation is not analogous. Meson does not support a build tool that is in stdenv by default, so basically every single use explicitly enumerates `[ meson ninja ]`. You cannot shoot yourself in the foot by just writing `[ meson ]`. However, given that the only build system Meson outputs to that works with Nixpkgs is Ninja, I think it would also be perfectly reasonable and good to have a `mesonHook` that also propagates `ninjaHook`. (And again, `mesonFlags = [ (lib.mesonFeature "backend" "xcode") ];` would always be there for the zero people who want it.)

We *already* impose a default; it’s just an inferior one. A world in which we impose no default at all may be better – although I’d argue that the use cases that want other generators are sufficiently niche that it’s by no means a clear win – but is not practical because of stdenv backwards‐compatibility limitations.

> Further, GNU Make comes for free because of our default `stdenv`. We do not write `nativeBuildInputs = [ cmake make ];` because `make` is already there.

That is the historical baggage I refer to. It’s not a good thing. There’s no reason stdenv should privilege `./configure && make && make install` builds in the way it does, especially now that people are well aware of their limitations and drawbacks and most modern packages use superior alternatives.

---

@NickCao Any luck with the `nixpkgs-review` run? I can run one on the community builders if it took too long for you.
