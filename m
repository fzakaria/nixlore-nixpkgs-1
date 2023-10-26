From: "fricklerhandwerk" <fricklerhandwerk@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] doc: consolidate info on manual linux kernel configs
Date: Thu, 26 Oct 2023 18:46:11 +0000
Message-ID: <263056.rc1373646818@nixpkgs.nixlore.dev>
In-Reply-To: <263056.r1700389584@nixpkgs.nixlore.dev>
References: <263056@nixpkgs.nixlore.dev> <263056.r1700389584@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/263056#discussion_r1373646818
X-GitHub-Login: fricklerhandwerk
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

File system locations won't age well, see also https://github.com/NixOS/rfcs/pull/140. The long-term solution in general would be to revamp and expose to the manual some in-code documentation to `buildLinux`, but this is too much to ask here because that's a quite a bit more involved. What we could do as a stop-gap is simply saying there is `pkgs.linuxKernel` and list the attributes as they are documented in the source. It's trickier with the common options. In lack of infrastructure to reference in-tree locations (unless I missed something @pennae) we can resort to pinned GitHub URLs.

```suggestion
 The function [`pkgs.buildLinux`](https://github.com/NixOS/nixpkgs/blob/f9d4f5f23ce7ccb7ad91d6d2150e367baf7014f6/pkgs/os-specific/linux/kernel/generic.nix) builds a kernel with [common configuration values](hthttps://github.com/NixOS/nixpkgs/blob/f9d4f5f23ce7ccb7ad91d6d2150e367baf7014f6/pkgs/os-specific/linux/kernel/common-config.nix). This is the preferred option unless you have a very specific use case. Most kernels packaged in Nixpkgs are built that way, and it will also generate kernels suitable for NixOS.
```
