From: "trofi" <trofi@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] cc-wrapper: broaden `useCcForLibs` condition
Date: Mon, 16 Sep 2024 10:43:03 +0000
Message-ID: <341715.c2352569044@nixpkgs.nixlore.dev>
In-Reply-To: <341715@nixpkgs.nixlore.dev>
References: <341715@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/341715#issuecomment-2352569044
X-GitHub-Login: trofi
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> That makes sense – so I guess you reckon this conditional should stay for the long‐term and maybe just the comment updated?

Yeah, I suggest keeping it. Updating the comment sounds fine.

> My hope is that we can get to a place where we’re packaging only the versions of GCC supported by upstream, which seems to be about ~4 at a time, if that changes the calculus any.

AFAIU it does not change much:

Every time `gcc` releases some backwards incompatible feature in the compiler and `libstdc++` in lockstep it usually breaks the build if we attempt to use new `libstdc++` headers+.so by old `gcc` (and the other way around).

But if all the supported compilers have a chance to backport the fix and upstream allows such a mix we might be fine eventually. Sometimes `gcc` does some tweaks to keep `libstdc++` buildable against `clang`, but I don't think older versions of `gcc` are supported much outside the `gcc` bootstrap itself.

To put the above into a few examples. Suppose we have a two versions of `gcc` and 6 artefacts:
- `old-gcc`, `new-gcc`` (the code generator)
- `old-libstdc++-headers` / `old-libstdc++-headers` (`<algorithm>` and friends)
- `old-libstdc++.so` / `new-libstdc++.so` (actual linked code for `-lstdc++`)

The best supported states are:
a. `old-gcc` / `old-libstdc++-headers` / `old-libstdc++.so`
b. `old-gcc` / `old-libstdc++-headers` / `new-libstdc++.so`
c. `new-gcc` / `new-libstdc++-headers` / `new-libstdc++.so`

AFAIU with this change `nixpkgs` will get the following mixes time to time:

1. `old-gcc`, `new-libstdc++-headers`, `new-libstdc++.so`: ok-ish, best effort(?) but might break on parsing of unguarded new features in headers added for new `gcc`.
2. `new-gcc`, `old-libstdc++-headers`, `old-libstdc++.so`: bad, breaks when new `gcc` expects fresh `c++` symbols out of `libstdc++.so`.

@jwakely, does `a/b/c` and `1/2` sound about right WRT `gcc` support and `libstdc++` version mismatch?
