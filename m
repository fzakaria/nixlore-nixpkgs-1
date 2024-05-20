From: "SomeoneSerge" <SomeoneSerge@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] linuxPackages.nvidia_x11.libXNVCtrl: make the shared library available
Date: Mon, 20 May 2024 00:17:01 +0000
Message-ID: <312811.rc1606132862@nixpkgs.nixlore.dev>
In-Reply-To: <312811.rc1606054078@nixpkgs.nixlore.dev>
References: <312811@nixpkgs.nixlore.dev> <312811.rc1606054078@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/312811#discussion_r1606132862
X-GitHub-Login: SomeoneSerge
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/os-specific/linux/nvidia-x11/libxnvctrl-build-shared-340.patch b/pkgs/os-specific/linux/nvidia-x11/libxnvctrl-build-shared-340.patch

I'd still like to get rid of the conditional patches. A part of the diff doesn't seem to be essential to the derivation, e.g. the `clean` (no-op for nix) and `all` (we have `makeFlags`/`makeTargets` for that) rules. Maybe omitting those we could have a single patch that successfully applies to all releases: adding nothing but the `.so` rule.
