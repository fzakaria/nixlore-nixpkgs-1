From: "DanielSidhion" <DanielSidhion@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] update the kernel config documentation to use `nix-shell`
Date: Fri, 03 Nov 2023 13:54:53 +0000
Message-ID: <265057.rc1381717821@nixpkgs.nixlore.dev>
In-Reply-To: <265057@nixpkgs.nixlore.dev>
References: <265057@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/265057#discussion_r1381717821
X-GitHub-Login: DanielSidhion
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/doc/builders/packages/linux.section.md b/doc/builders/packages/linux.section.md
> @@ -18,23 +18,38 @@ How to add a new (major) version of the Linux kernel to Nixpkgs:
> [...]
> -        $ make menuconfig ARCH=arch
> -        ```
> +    3. Then for each supported platform (`i686`, `x86_64`, `uml`) do the following:
> 
> -    5.  Copy `.config` over the new config file (e.g., `config-2.6.22-i686-smp`).
> +       1. Make a copy from the old config (e.g., `config-2.6.21-i686-smp`) to the new one (e.g., `config-2.6.22-i686-smp`).
> +
> +       2. Copy the config file for this platform (e.g., `config-2.6.22-i686-smp`) to `.config` in the unpacked kernel source tree.

I just decided to go through these instructions because they seemed weird to me - we don't have these config files anymore in `nixpkgs`. I'm afraid these instructions are wildly outdated (as one can guess by the kernel version used in the example), and not relevant anymore. From my experience dealing with the kernel builds in `nixpkgs`, the configs come from [common-config.nix](https://github.com/NixOS/nixpkgs/blob/master/pkgs/os-specific/linux/kernel/common-config.nix) now. There simply is no `config-*` file that can be used to follow these instructions.

Out of curiosity, I decided to figure out where the instructions come from, and looks like they're at least ~16 years old: https://github.com/NixOS/nixpkgs/blob/d145a966abee342e31c609dddb165d019b1225a7/pkgs/os-specific/linux/kernel/README

I'm not deeply familiar with the process to add new kernels in `nixpkgs`. I only became familiar with some parts of the kernel build process lately, but I'm willing to do some work to figure out up-to-date instructions for this (since I'm already modifying the docs on this in another PR anyway). I'm not sure if this is the right place to do this, but my initial starting point would be to ping folks who seem to be regulars at updating the kernel (can check through commit history) to see if they all follow a particular process.
