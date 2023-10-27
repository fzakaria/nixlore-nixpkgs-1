From: "DanielSidhion" <DanielSidhion@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] doc: consolidate info on manual linux kernel configs
Date: Fri, 27 Oct 2023 12:47:08 +0000
Message-ID: <263056.rc1374528129@nixpkgs.nixlore.dev>
In-Reply-To: <263056.rc1373654617@nixpkgs.nixlore.dev>
References: <263056@nixpkgs.nixlore.dev> <263056.rc1373654617@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/263056#discussion_r1374528129
X-GitHub-Login: DanielSidhion
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/doc/builders/packages/linux.section.md b/doc/builders/packages/linux.section.md
> @@ -2,9 +2,12 @@
>  
>  The Nix expressions to build the Linux kernel are in [`pkgs/os-specific/linux/kernel`](https://github.com/NixOS/nixpkgs/blob/master/pkgs/os-specific/linux/kernel).
>  
> -The function that builds the kernel has an argument `kernelPatches` which should be a list of `{name, patch, extraConfig}` attribute sets, where `name` is the name of the patch (which is included in the kernel’s `meta.description` attribute), `patch` is the patch itself (possibly compressed), and `extraConfig` (optional) is a string specifying extra options to be concatenated to the kernel configuration file (`.config`).
> +[`pkgs/os-specific/linux/kernel/generic.nix`](https://github.com/NixOS/nixpkgs/blob/master/pkgs/os-specific/linux/kernel/generic.nix) builds a kernel with common config values (defined in [`pkgs/os-specific/linux/kernel/common-config.nix`](https://github.com/NixOS/nixpkgs/blob/master/pkgs/os-specific/linux/kernel/common-config.nix)), and is exposed in `pkgs.buildLinux`. This is the preferred option unless you have a very specific use case. Most kernels packaged in Nixpkgs are built through it, and it will also generate kernels suitable for NixOS.
> +[`pkgs/os-specific/linux/kernel/manual-config.nix`](https://github.com/NixOS/nixpkgs/blob/master/pkgs/os-specific/linux/kernel/manual-config.nix) requires all configs to be passed and is much closer to a minimal build. It is exposed in `pkgs.linuxManualConfig`.

Removed the "minimal build" qualifier (which in a way is subjective) and expanded on what I wanted to mean with that.
To stay consistent with the previous reference to `pkgs.buildLinux`, I'm sticking with `pkgs.linuxManualConfig` here as well. Let me know if you think it's preferable to change those to their `pkgs.linuxKernel.*` equivalents, but I believe most resources out there reference the top level attributes instead.
