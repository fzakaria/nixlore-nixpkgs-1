From: "aviallon" <aviallon@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Release Schedule for 24.11
Date: Tue, 19 Nov 2024 22:02:22 +0000
Message-ID: <339153.c2486843291@nixpkgs.nixlore.dev>
In-Reply-To: <339153@nixpkgs.nixlore.dev>
References: <339153@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/339153#issuecomment-2486843291
X-GitHub-Login: aviallon
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

How does one properly override the kernel source with NixOS 24.11?
Before, I overrode `pkgs.linuxKernel.kernels.xanmod.main` with `override`, now it seems like I need to use `pkgs.linuxKernel.kernels.linux_xanmod_latest.overrideAttrs` instead.
I have issues though with `modDirVersion` being wrong while being set in my `overrideAttrs` (whereas it worked before).

**Edit**: By looking at the source, it looks like what I need to do is:
```nix
pkgs.linuxKernel.kernels.xanmodKernels { variant = "main"; argsOverride = myAttrs; }
```
