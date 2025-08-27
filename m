From: "andre4ik3" <andre4ik3@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] fex: Add support for library forwarding
Date: Wed, 27 Aug 2025 13:11:52 +0000
Message-ID: <413255.c3228156813@nixpkgs.nixlore.dev>
In-Reply-To: <413255@nixpkgs.nixlore.dev>
References: <413255@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/413255#issuecomment-3228156813
X-GitHub-Login: andre4ik3
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> is there any reference configuration for running steam with fex-emu on nixos

I'm working on it. Currently it can kinda run `vulkaninfo` and `vkcube` but it has to use a `LD_LIBRARY_PATH` wrapper `run-with-fex` and patches to the `fex` package to `patchelf` the RPATHs of the libraries. I'm going to wrap the `FEXInterpreter` binfmt registry with it soon so it won't be needed though.

It works perfectly for non-GUI apps (that's my main use case for it) and can just straight compile and run most things in native `nixpkgs#legacyPackages.x86_64-linux` because it's configured as an emulator in the Nix sandbox.

Regarding GUI apps and games: you can see the current progress in the link below. If you set the package set to `nixpkgs.legacyPackages.x86_64-linux`, then you can just `nix run nixpkgs#legacyPackages.x86_64-linux.vkmark` and it will "just work". `glxgears` and most Wayland/X11 apps (e.g. KDE apps like Kate) also work. I accomplished this by wrapping the thunks with the needed RPATHs inside the module (instead of in the FEX package). Still having trouble getting Steam to work, but it's pretty close.

I haven't tested RootFS, try it and see if it works. You'll have to use another distro RootFS -- there's no support for a NixOS RootFS and there probably won't be, since the RootFS is only needed for distros that have a single `/usr/lib` with all the libraries, where the x86 and aarch64 libraries would conflict.

Code: https://github.com/andre4ik3/nixpkgs/blob/fex_library_forwarding/nixos/modules/virtualisation/fex.nix

(depends on this PR, #434136, and #432411)
