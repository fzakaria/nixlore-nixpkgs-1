From: "philiptaron" <philiptaron@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] nixos: Support systemd-gpt-auto-root
Date: Tue, 19 Mar 2024 15:07:25 +0000
Message-ID: <282022.rc1530578106@nixpkgs.nixlore.dev>
In-Reply-To: <282022.rc1529476096@nixpkgs.nixlore.dev>
References: <282022@nixpkgs.nixlore.dev> <282022.rc1529476096@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/282022#discussion_r1530578106
X-GitHub-Login: philiptaron
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/system/boot/systemd/initrd.nix b/nixos/modules/system/boot/systemd/initrd.nix
> @@ -371,7 +389,12 @@ in {
>        "autofs"
>        # systemd-cryptenroll
>      ] ++ lib.optional cfg.enableTpm2 "tpm-tis"
> -    ++ lib.optional (cfg.enableTpm2 && !(pkgs.stdenv.hostPlatform.isRiscV64 || pkgs.stdenv.hostPlatform.isArmv7)) "tpm-crb";
> +    ++ lib.optional (cfg.enableTpm2 && !(pkgs.stdenv.hostPlatform.isRiscV64 || pkgs.stdenv.hostPlatform.isArmv7)) "tpm-crb"
> +    ++ lib.optional cfg.package.withEfi "efivarfs";

> > I actually have a similar objection to autofs, but it has never caused enough problems for me to try fixing it.
>
> `autofs` is required for systemd to boot as far as I am aware. as systemd ships with some required `.automount` units

From the docs on [CONFIG_AUTOFS_FS](https://www.kernelconfig.io/config_autofs_fs?arch=x86&kernelversion=6.7.10):

> The automounter is a tool to automatically mount remote file systems on demand. This implementation is partially kernel-based to reduce overhead in the already-mounted case; this is unlike the BSD automounter (amd), which is a pure user space daemon.
>
> To use the automounter you need the user-space tools from <https://www.kernel.org/pub/linux/daemons/autofs/>; you also want to answer Y to "NFS file system support", below.
>
> To compile this support as a module, choose M here: the module will be called autofs.
>
> If you are not a part of a fairly large, distributed network or don't have a laptop which needs to dynamically reconfigure to the local network, you probably do not need an automounter, and can say N here.

I only see [one `.automount` unit that ships with systemd](https://github.com/systemd/systemd/blob/main/units/proc-sys-fs-binfmt_misc.automount) and it looks trivially replaceable.
