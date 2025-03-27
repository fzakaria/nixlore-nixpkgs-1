From: "lzcunt" <lzcunt@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] Add Xen multiboot kernel to bootspec and package, refactor boot options, add xen bootspec support to Limine
Date: Thu, 27 Mar 2025 14:28:23 +0000
Message-ID: <393287.rc2016805384@nixpkgs.nixlore.dev>
In-Reply-To: <393287.patch.647c04f2e97a@nixpkgs.nixlore.dev>
References: <393287@nixpkgs.nixlore.dev> <393287.patch.647c04f2e97a@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/393287#discussion_r2016805384
X-GitHub-Login: lzcunt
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

xenEfi is supposed to be a EFI executable, eh? Why are we using multiboot2 to boot it? Maybe try `protocol: efi`? I am currently rebuilding my system to test if multiboot2 works then I'll try efi chainloading if it doesn't (which is what I expect)
