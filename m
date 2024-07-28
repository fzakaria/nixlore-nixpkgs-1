From: "kkoniuszy" <kkoniuszy@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: bitwig-studio: vulkan fails to create a GPU accelerated window surface (Solution: Don't use AMDVLK)
Date: Sun, 28 Jul 2024 08:02:55 +0000
Message-ID: <330577.c2254384662@nixpkgs.nixlore.dev>
In-Reply-To: <330577@nixpkgs.nixlore.dev>
References: <330577@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/330577#issuecomment-2254384662
X-GitHub-Login: kkoniuszy
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Also, to add, it seems this library wasn't added to the derivation either...not that it fixes my Vulkan issue, but it may be causing some other issues!

Bitwig bundles its own `libxcb-imdkit.so.1` for some reason, see `46db845jdqgwx6wm7pj5z381ysmgcgly-bitwig-studio-5.2/libexec/lib/bitwig-studio/libxcb-imdkit.so.1`. I'm not sure if it's just the original version that could be replaced with the nixpkgs one, or does it have some unofficial patches.    

-----

The Vulkan stuff works for me.

```
[2024-7-28 9:49:35.948 info] resolving Bitwig Graphics JNI
[2024-7-28 9:49:35.948 info] successfuly resolved Bitwig Graphics JNI
[2024-7-28 9:49:35.950 skia info] checking if Vulkan is available...
[2024-7-28 9:49:35.980 skia info] Using "AMD Radeon RX 6800 XT (RADV NAVI21)" vulkan physical device
[2024-7-28 9:49:35.998 skia info] Vulkan is available
[2024-07-28 09:49:35.999 windowing-system-core info] Initializing graphics backend using skia-vulkan
[2024-07-28 09:49:35.999 skia-graphics info] Initializing Skia graphics backend using vulkan
[2024-7-28 9:49:35.999 skia info] begin skia initialization
[2024-7-28 9:49:36.007 skia info] skia Library initialized
[2024-7-28 9:49:36.007 skia info] selected rendering backend: 3
```

and a few seconds later it creates the GPU context succesfully

```
[2024-7-28 9:49:40.491 skia info] about to create GPU context: 3
[2024-07-28 09:49:40.510 package-manager info] Finished scanning for available packages
[2024-7-28 9:49:40.520 skia info] Using "AMD Radeon RX 6800 XT (RADV NAVI21)" vulkan physical device
[2024-7-28 9:49:40.542 skia info] GPU context created
```

We have a similar setup, so I'm not sure what's going on:

 - system: `"x86_64-linux"`
 - host os: `Linux 6.10.1-nixos-cachy-bore-rt, NixOS, 24.11 (Vicuna), 24.11.20240726.7613bd7`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Lix, like Nix) 2.90.0`
 - channels(root): `"nixos"`
 - nixpkgs: `/etc/nix/path/nixpkgs`

My DE is Plasma 6 with Wayland if that could be somehow relevant, but you seem to be using it as well from the looks of that Kompare screenshot.
