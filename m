From: "AndersonTorres" <AndersonTorres@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] chromaprint: add patch for FFmpeg 7
Date: Sun, 04 Aug 2024 19:08:29 +0000
Message-ID: <331795.c2267639193@nixpkgs.nixlore.dev>
In-Reply-To: <331795@nixpkgs.nixlore.dev>
References: <331795@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/331795#issuecomment-2267639193
X-GitHub-Login: AndersonTorres
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Although this being too off-topic, I want to vent some extra things.

> The vast majority of CMake packages work just fine, and build faster, with Ninja. Opting out for the few that don’t would be better than the status quo, and as simple as `cmakeFlags = [ "-G" "Unix Makefiles" ];`. The same mechanism would also work for the unlikely case where someone wants (and manages) to get Visual Studio running inside a Nix derivation, just as they would have to now with the pre‐existing Make default.

My point is to not choose any winner. Winners always come and winners always go.

Indeed Python 2 was one of those superior winners that fade away -  and because of it we no longer distribute Palemoon from sources.

But I digress...

> The situation is not analogous. Meson does not support a build tool that is in stdenv by default, so basically every single use explicitly enumerates `[ meson ninja ]`. You cannot shoot yourself in the foot by just writing `[ meson ]`.

IMHO decoupling Meson from Ninja was a fortuitously correct design decision, and it should be set as the example, despite the historical context that lead to this.

In other words, "We do this way because it was not possible to do otherwise in the distant past" is not relevant.

> 
> We _already_ impose a default; it’s just an inferior one.

My point is _we should not impose a default_, even a superior one.

If Cmake+Ninja is really superior, it is not hard to write something like `buildCmakePlusNinjaPackage { . . . }` the same way we are doing with other language ecosystems.

----------

> That is the historical baggage I refer to. It’s not a good thing. There’s no reason stdenv should privilege `./configure && make && make install` builds in the way it does, especially now that people are well aware of their limitations and drawbacks and most modern packages use superior alternatives.

Ehr... _What if_ NixOS project started today?

It would not be an overstatement to say anything in the open source territories depends on GCC, in terms of indirect/bootstrap dependencies.
What other compiler suite we have?
- Modern system langs like Zig and Rust depend on themselves, and their bootstraps depend on C++
  - in a different perspective, the same can be said about CMake, Ninja, Meson and almost any other build system in this existence
- The current GCC and Clang/LLVM depend on C++ compilers
- Currently the only [boostrapping project](https://bootstrappable.org/projects.html) worth some consideration is maintaining GCC 4.7, the most recent GCC that can be built by a C compiler.

And GCC will not abandon Autotools in any reasonably short amount of time - despite [themselves recognizing the drawbacks](https://lists.gnu.org/archive/html/autoconf/2021-01/msg00049.html).

So, I think that a preliminary version of NixOS written today from scratch would deal with `./configure && make && make install` as default by the raw impossibility to do otherwise.

But this is going to be too off-topic.
