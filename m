From: "digitalrane" <digitalrane@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] Add Xen multiboot kernel to bootspec and package, refactor boot options, add xen bootspec support to Limine
Date: Thu, 27 Mar 2025 22:22:37 +0000
Message-ID: <393287.rc2017670538@nixpkgs.nixlore.dev>
In-Reply-To: <393287.rc2016805384@nixpkgs.nixlore.dev>
References: <393287@nixpkgs.nixlore.dev> <393287.rc2016805384@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/393287#discussion_r2017670538
X-GitHub-Login: digitalrane
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/system/boot/loader/limine/limine-install.py b/nixos/modules/system/boot/loader/limine/limine-install.py
> @@ -122,18 +131,72 @@ class BootSpec:
> [...]
> +        # the final module is the initrd
> +        entry_footer += "module_path: " + get_kernel_uri(bootspec.initrd) + "\n"
> +    # load Xen dom0 as the executable, generate entries for EFI and BIOS boot
> +    if config("efiSupport") and "xenEfi" in boot_spec.xen:
> +        entry += entry_header
> +        entry += "protocol: multiboot2\n"
> +        entry += "path: " + get_copied_path_uri(bootspec.xen["xenEfi"], "xen") + "\n"
> +        entry += entry_footer

Unfortunately I don't have hardware free for this, but yes it's possible it should be the multiboot binary, or the EFI UKI directly as an EFI payload, I'm not sure what will work best. I elaborated below on the usage of multiboot1 however, as multiboot2 did not work under Limine for the Xen multiboot binary when BIOS booting.
