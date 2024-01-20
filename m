From: "SomeoneSerge" <SomeoneSerge@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] cc-wrapper: relocate proprietary-compiler-specific material
Date: Sat, 20 Jan 2024 14:22:46 +0000
Message-ID: <282220.rc1460466516@nixpkgs.nixlore.dev>
In-Reply-To: <282220.patch.ee9a233b6877@nixpkgs.nixlore.dev>
References: <282220@nixpkgs.nixlore.dev> <282220.patch.ee9a233b6877@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/282220#discussion_r1460466516
X-GitHub-Login: SomeoneSerge
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/build-support/cc-wrapper/default.nix b/pkgs/build-support/cc-wrapper/default.nix

Hi Adam,

Well this is wonderful. It had escaped my attention that the current implementation of `stdenvAdapters.useLibsFrom` passing the unwrapped `cc.cc` in `gccForLibs` means there's nothing on the way to inspect the old wrapper's `cxxStdlib` and whether it was libc++. This means that the "adapter" is now only functional when `gccForLibs` is populated from a gcc+libstdc++ stdenv, not from a libc++ one.

Note that there also remains one more cc-wrapper composability issue regarding the propagation of e.g. `coreutils` when creating new wrappers, as mentioned in https://github.com/NixOS/nixpkgs/pull/281750#discussion_r1457529000.

Note that this functionality, still half-broken as we've established above, is not in any way specific to any "proprietary compilers", it's specific to the general software that expects older toolchains, e.g. the non-proprietary tensorflow: https://github.com/NixOS/nixpkgs/blob/8b397b2bfbf45b4d5a7ddfefe94050ce7e4a996d/pkgs/top-level/python-packages.nix#L14190
This is especially relevant during the post-staging phases (i.e. now) when we get lots of failures from gcc major version updates, including in packages with many reverse dependencies.

A review would have helped a ton in getting things right early, fixing the obvious mistakes, and in pruning the garbage. The PR was open for three weeks for people to object or demand changes. I had notified people adjacent to the cc-wrapper, e.g. rrbutani, whose one year-old patchwork I based the PR off, and Daniel. I had asked for advice on discourse and later in the ["Nix/NixOS Contributions"](https://matrix.to/#/%23dev%3Anixos.org/%242UkDW0cPGGY_N1wBnk1ShKn6UeSm02jtOeAP41TxGfs?via=someonex.net&via=matrix.org&via=snug.si&via=turbo.ooo) and the ["Stdenv"](https://matrix.to/#/%23stdenv%3Anixos.org/%24jhoyDDs4_NDkhlkmBihy57cv9OSaRkg8zO17cTbr5-0?via=someonex.net&via=matrix.org&via=kde.org&via=matrix.mit.edu) matrix channels. Nobody came up with any suggestions at the time (save for the idea to move the bulk of the logic out into a new "stdenv adapter"), and nobody thought e.g. to redirect me to you. I get that, I do not expect people to be available 365 days in the year. I also don't expect people never to "touch" the parts that I maintain in Nixpkgs unless I intervene in a timely manner.

If you're still convinced I made the wrong call, please feel free to bring this up in any of the public channels suitable for policy discussions. Pushing dramatic commit messages straight into master doesn't really help with anything.

I would really much prefer if you would speak directly to me and react to my messages (https://github.com/NixOS/nixpkgs/pull/281750 and https://github.com/NixOS/nixpkgs/pull/275947#issuecomment-1898156014). I'm very glad to see https://github.com/NixOS/nixpkgs/pull/282221 open. Thanks for bringing it to my attention too, I consider an advancement in this conversation.

I'm interested in having a clean and composable cc-wrapper (or any alternative way to configure toolchains). Whatever we had encountered back in https://github.com/NixOS/nixpkgs/pull/223664 https://github.com/NixOS/nixpkgs/issues/225493 https://github.com/NixOS/nixpkgs/issues/220341#issuecomment-1501210485 wasn't clean enough for me to be able to infer any context or build a notion of the public interface. This lead up to us relying on the correct libstdc++ being picked up by the compiler pretty much accidentally (https://github.com/NixOS/nixpkgs/pull/225661#discussion_r1164564576) for several months. I get the impression that you must be one deeply invested in the wrapper and set on refactoring it, and that's great: I want to collaborate with somebody with this background. I hope that this message will be the only one where I resort to instigating drama, and that the further exchange will be technical, because I don't want to waste your time or mine.

Cheers
