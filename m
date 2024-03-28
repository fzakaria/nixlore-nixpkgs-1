From: "ncfavier" <ncfavier@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Xorg loads wrong GLX extension with Nvidia Legacy 390 driver
Date: Thu, 28 Mar 2024 16:49:13 +0000
Message-ID: <299684.c2025674011@nixpkgs.nixlore.dev>
In-Reply-To: <299684@nixpkgs.nixlore.dev>
References: <299684@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/299684#issuecomment-2025674011
X-GitHub-Login: ncfavier
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The code that generates the `ModulePath` part of the config was last touched by @delroth in https://github.com/NixOS/nixpkgs/pull/230186, and before that 15 years ago.

That PR improved reproducibility by sorting the directories *within* a store path, but also reduced reproducibility by sorting the store paths themselves, making the order dependent on their hashes.

It should be easy enough to keep the intended order of `services.xserver.modules` specified [here](https://github.com/NixOS/nixpkgs/blob/8f72bd17eae0d1a7fcb63e3f1a3baa7dadebef68/nixos/modules/services/x11/xserver.nix#L802-L806) (note that drivers come before `xorgserver`) while listing the contents of each module reproducibly; I'll open a PR shortly.

Another option would be to merge all the `modules` into a single `ModulePath` with `buildEnv`; this would fix this specific issue since the nvidia packages have a [higher](https://github.com/NixOS/nixpkgs/blob/8f72bd17eae0d1a7fcb63e3f1a3baa7dadebef68/pkgs/os-specific/linux/nvidia-x11/generic.nix#L243) `meta.priority` than `xorgserver`, but I don't know about other drivers.
