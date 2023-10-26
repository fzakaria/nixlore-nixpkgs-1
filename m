From: "fricklerhandwerk" <fricklerhandwerk@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] doc: consolidate info on manual linux kernel configs
Date: Thu, 26 Oct 2023 18:57:03 +0000
Message-ID: <263056.rc1373671961@nixpkgs.nixlore.dev>
In-Reply-To: <263056.r1700389584@nixpkgs.nixlore.dev>
References: <263056@nixpkgs.nixlore.dev> <263056.r1700389584@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/263056#discussion_r1373671961
X-GitHub-Login: fricklerhandwerk
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/doc/builders/packages/linux.section.md b/doc/builders/packages/linux.section.md
> @@ -39,3 +42,33 @@ How to add a new (major) version of the Linux kernel to Nixpkgs:
>  4.  Test building the kernel: `nix-build -A linuxKernel.kernels.kernel_2_6_22`. If it compiles, ship it! For extra credit, try booting NixOS with it.
>  
>  5.  It may be that the new kernel requires updating the external kernel modules and kernel-dependent packages listed in the `linuxPackagesFor` function in `linux-kernels.nix` (such as the NVIDIA drivers, AUFS, etc.). If the updated packages aren’t backwards compatible with older kernels, you may need to keep the older versions around.
> +
> +## Manual kernel configs {#sec-manual-kernel-configs}
> +
> +Sometimes it may not be desirable to use kernels built with `pkgs.buildLinux`, especially if most of the default configuration has to be altered or disabled to achieve a kernel as expected by the target use case. An example of this is building a kernel for use in a VM or micro VM. You can use `pkgs.linuxManualConfig` in these cases. It requires the `src`, `version`, and `configfile` attributes to be specified. An example usage:

Please use one line per sentence, it make suggestions cleaner (and easier on mobile). Wrap the example in an `:::{example}` block.
