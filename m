From: "aidalgol" <aidalgol@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] linuxPackages.nvidia_x11.libXNVCtrl: make the shared library available
Date: Mon, 20 May 2024 11:40:25 +0000
Message-ID: <312811.c2120286653@nixpkgs.nixlore.dev>
In-Reply-To: <312811@nixpkgs.nixlore.dev>
References: <312811@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/312811#issuecomment-2120286653
X-GitHub-Login: aidalgol
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> 1. It seems that patching `Makefile`s takes approximately the same amount of code as shipping our own ad hoc `CMakeLists.txt` would have...

Do you mean for all of `nvidia_x11`, or just `libXNVCtrl`?

> 2. It seems that upstream does not distribute shared libraries, so it feels kind of arbitrary that MangoHUD should use it as one.

MangoHUD is not the only package in nixpkgs that references `libXNVCtrl`.

- `psensor`
- `nvfancontrol`
- `monitor` (yes, it's really called just "monitor")
- `vibrantlinux`
- `conky`

But I don't know whether any of those try to link dynamically.  It sounds as if Conky does: [Installing libxnvctrl (525.60.11-2) breaks dependency ‘libXNVCtrl.so=0-64’ required by conky](https://forum.manjaro.org/t/installing-libxnvctrl-525-60-11-2-breaks-dependency-libxnvctrl-so-0-64-required-by-conky/127981/2).

Looking at other Linux distributions, at least Arch patches `libXNVCtrl` similarly.

- https://bugs.archlinux.org/task/76702
- https://archlinux.org/packages/extra/x86_64/libxnvctrl/

> 3. Further on MangoHUD, these probably should be in `buildInputs`: https://github.com/NixOS/nixpkgs/blob/dbeb624729a7c6308d6a945b0a1fbafd001c2813/pkgs/tools/graphics/mangohud/default.nix#L190-L194

That I'm not too sure about.  If someone is using `mangohud` installed via "standalone" home-manager, and they update that more frequently than their system configuration, wouldn't `mangohud` have a newer version than the system's driver?
