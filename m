From: "valpackett" <valpackett@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] fex: Add support for library forwarding
Date: Mon, 11 Aug 2025 17:54:20 +0000
Message-ID: <413255.c3176145499@nixpkgs.nixlore.dev>
In-Reply-To: <413255@nixpkgs.nixlore.dev>
References: <413255@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/413255#issuecomment-3176145499
X-GitHub-Login: valpackett
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

FEX's RootFS feature is only *really* needed for resolving the same paths differently based on emulated vs. native execution. FEX absolutely works fine without a RootFS in a properly mixed/multilib system – I managed to get it to run Steam games both using Nix-on-non-NixOS (see research above) and [Flatpak with hacks](https://github.com/FEX-Emu/FEX/discussions/4724).

@qbisi what you're probably missing for library forwarding is making ThunksDB.json point to the Nix store paths of the x86_64 libGL that your glxinfo loads, see https://github.com/NixOS/nixpkgs/pull/413255#issuecomment-3050471149 above.

(Specifically for **forwarding**, you're **not** required to have an `/run/opengl-driver` pointing to x86 Mesa in the x86 emulated world – the `/run/opengl-driver` path comes from nixpkgs' build of [GLVND](https://github.com/NVIDIA/libglvnd), which is what applications load when they load `libGL`. GLVND then dynamically loads the actual driver to delegate to; what we intercept with FEX forwarding is that first `libGL` directly loaded by the application, i.e. GLVND itself.)

…ThunksDB is actually the most "painful" part of using Nix for this. Maybe the package could provide a ThunksDB generator function that takes in x86/64 `pkgs` and makes a json file for them that the outer user nix code would install? To improve the whole situation with

> we can't use the store paths without adding false dependencies in FEX to each library that it supports forwarding for
