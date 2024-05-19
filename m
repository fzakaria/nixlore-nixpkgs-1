From: "aidalgol" <aidalgol@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] linuxPackages.nvidia_x11.libXNVCtrl: make the shared library available
Date: Sun, 19 May 2024 18:51:10 +0000
Message-ID: <312811.rc1606084602@nixpkgs.nixlore.dev>
In-Reply-To: <312811.rc1606054078@nixpkgs.nixlore.dev>
References: <312811@nixpkgs.nixlore.dev> <312811.rc1606054078@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/312811#discussion_r1606084602
X-GitHub-Login: aidalgol
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/os-specific/linux/nvidia-x11/libxnvctrl-build-shared-340.patch b/pkgs/os-specific/linux/nvidia-x11/libxnvctrl-build-shared-340.patch

There's no make rule for a `.so` file in `xnvctrl.mk` (or anywhere that I can see), so I don't think we can do this via `make` arguments.  We could possibly just bypass `make` entirely and invoke the commands directly in a custom `buildPhase`, but I'm not sure whether that would be more maintainable.
