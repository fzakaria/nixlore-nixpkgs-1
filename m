From: "Liamolucko" <Liamolucko@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] muvm: init from krun as 0.2.0
Date: Wed, 19 Feb 2025 02:11:47 +0000
Message-ID: <347792.c2667343848@nixpkgs.nixlore.dev>
In-Reply-To: <347792@nixpkgs.nixlore.dev>
References: <347792@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/347792#issuecomment-2667343848
X-GitHub-Login: Liamolucko
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> I was trying to run muvm on my machine (M1) with Asahi and NixOS using this module, but I kept getting same thread panic error as @diegobfernandez and @Liamolucko. I tried updating muvm, [libkrun](https://github.com/containers/libkrun), and [libkrunfw](https://github.com/containers/libkrunfw), along with applying muvm [PR #38](https://github.com/AsahiLinux/muvm/pull/38), but to no avail. Has anyone else found a way of running muvm on Asahi on NixOS? @RossComputerGuy, it seems you have spent some time thinking about this and help would be appreciated. Being able to use wine to run windows executables would be quite nice. Currently, the method proposed by @bhenson in [NixOS Discourse](https://discourse.nixos.org/t/running-wine-on-nixos-on-apple-silicon/45884), while a bit unorthodox, has been the most functional that I have come across.

Did you try using Asahi's fork of virglrenderer like I suggested?

> ```nix
> virglrenderer = prev.virglrenderer.overrideAttrs (old: {
>   src = final.fetchurl {
>     url = "https://gitlab.freedesktop.org/asahi/virglrenderer/-/archive/asahi-20241205.2/virglrenderer-asahi-20241205.2.tar.bz2";
>     hash = "sha256-mESFaB//RThS5Uts8dCRExfxT5DQ+QQgTDWBoQppU7U=";
>   };
>   mesonFlags = old.mesonFlags ++ [ (final.lib.mesonOption "drm-renderers" "asahi-experimental") ];
> });
> ```

I've been able to get GUI programs working, as well as x86 emulation; I haven't tried Wine, though. GPU acceleration for x86 programs doesn't work, since although a rootfs isn't needed for most Nix stuff thanks to everything using absolute paths to the x86 versions of their dependencies anyway, that isn't the case for GPU drivers: programs that need them will link against whatever's in `/run/opengl-driver*`. So a rootfs which only contains `/run/opengl-driver*` will be needed.
