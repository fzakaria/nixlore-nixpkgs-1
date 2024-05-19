From: "SomeoneSerge" <SomeoneSerge@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] linuxPackages.nvidia_x11.libXNVCtrl: make the shared library available
Date: Sun, 19 May 2024 15:24:33 +0000
Message-ID: <312811.rc1606054078@nixpkgs.nixlore.dev>
In-Reply-To: <312811@nixpkgs.nixlore.dev>
References: <312811@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/312811#discussion_r1606054078
X-GitHub-Login: SomeoneSerge
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/os-specific/linux/nvidia-x11/libxnvctrl-build-shared-340.patch b/pkgs/os-specific/linux/nvidia-x11/libxnvctrl-build-shared-340.patch

Looking at https://github.com/NVIDIA/nvidia-settings/blob/4e4bb3fecbbdd902d6f4bc6bbfb9902043c5c7f6/src/libXNVCtrl/Makefile#L39-L53, it seems that we could build the `.so` just by invoking `make` with appropriate arguments. I think that'd be more maintainable than patching `Makefile` per-release.

If we wish to build both the static and the shared object in a single derivation we'd still have to define a custom `buildPhase`, but I think that's OK.
