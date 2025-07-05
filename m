From: "OPNA2608" <OPNA2608@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Build failure: rustc for powerpc64 ELFv2 ABI
Date: Sat, 05 Jul 2025 22:07:48 +0000
Message-ID: <416907.c3040330893@nixpkgs.nixlore.dev>
In-Reply-To: <416907@nixpkgs.nixlore.dev>
References: <416907@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/416907#issuecomment-3040330893
X-GitHub-Login: OPNA2608
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> `kexec-tools` hardcoding ELFv2 for PowerPC no-matter-what

https://github.com/NixOS/nixpkgs/pull/422007 will switch to selectively applying that only when necessary. You can search through my other open PRs to find other ELFv1 patches to apply.

(I've also run into the `wcwidth` thing in `ncurses`. I'd like to figure out a nice patch for that instead of just hacking in `-Wno-implicit-function-declaration`, but for now that overlay will work)

> which led me to believe ELFv2 would actually work better out-of-the-box

It was further in native bootstrapping because ELFv2 was the default on our end. But I ran into issues like `valgrind` failing pretty hard when trying to analyse ELFv2 binaries produced by us, and never found a solution for that. Along with any project that requires downloading & executing precompiled binaries using ELFv1 on this platform, which would require either a cross setup to run ELFv1 stuff to compile ELFv2 stuff for use in further bootstrapping, or vendoring patched & precompiled ELFv2 builds of stuff like `rustc` and `ghc`. So it got left in this state for awhile while I was busy with other things.

I'm planning to eventually switch the default ABI down to ELFv1 once I got native stuff decently far, but for now it's not a priority of mine. I'll submit PRs as my machine works its way through packages.
