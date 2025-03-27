From: "lzcunt" <lzcunt@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] Add Xen multiboot kernel to bootspec and package, refactor boot options, add xen bootspec support to Limine
Date: Thu, 27 Mar 2025 14:37:55 +0000
Message-ID: <393287.rc2016826492@nixpkgs.nixlore.dev>
In-Reply-To: <393287.patch.647c04f2e97a@nixpkgs.nixlore.dev>
References: <393287@nixpkgs.nixlore.dev> <393287.patch.647c04f2e97a@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/393287#discussion_r2016826492
X-GitHub-Login: lzcunt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/system/boot/loader/limine/limine-install.py b/nixos/modules/system/boot/loader/limine/limine-install.py
> @@ -122,18 +131,72 @@ class BootSpec:
> [...]
> +        entry += entry_footer
> +    elif config("biosSupport") and "xenMultiboot" in boot_spec.xen:
> +        entry += entry_header
> +        entry += "protocol: multiboot\n"
> +        entry += (
> +            "path: " + get_copied_path_uri(bootspec.xen["xenMultiboot"], "xen") + "\n"
> +        )
> +        entry += entry_footer

And why is xenMultiboot using multiboot1? Does Xen support both or does it only support multiboot1? Does xenMultiboot require a BIOS system? We can boot multiboot protocol kernels on EFI systems too.

Please not that `!efiSupport == biosSupport`, one of them has to be enabled but both of them can be enabled at the same time too - in which case this conditional has a logic error and will result in an unbootable configuration when booted with CSM on. I suggest booting either with multiboot all the time (regardless of the system being BIOS or EFI) or booting with multiboot on !biosSupport else booting with xenEfi on efiSupport (!biosSupport && !efiSupport is an unsupported unbootable configuration right now anyways).

TL;DR: we should pick (either always use or prefer) the "lowest common protocol" (which is multiboot because it can be used regardless of firmware) to not result in unbootable systems.
