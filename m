From: "digitalrane" <digitalrane@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] Add Xen multiboot kernel to bootspec and package, refactor boot options, add xen bootspec support to Limine
Date: Thu, 27 Mar 2025 22:13:09 +0000
Message-ID: <393287.rc2017663310@nixpkgs.nixlore.dev>
In-Reply-To: <393287.rc2016826492@nixpkgs.nixlore.dev>
References: <393287@nixpkgs.nixlore.dev> <393287.rc2016826492@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/393287#discussion_r2017663310
X-GitHub-Login: digitalrane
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

I mentioned I haven't specifically tested EFI booting with this config as I don't have hardware handy - so I don't have a concrete answer on the best approach for EFI. The multiboot2 support should work, and should work for EFI, but it does not work for BIOS booting and the multiboot1 module needs to be used, as the multiboot2 module complains about a missing required section. The specific message & case I was hitting is [here](https://github.com/limine-bootloader/limine/blob/v9.x/common/protos/multiboot2.c#L216) in the Limine code. It's also possible we could just EFI boot the combined EFI image (the UKI) instead of using multiboot, but it was my understand we should be able to multiboot on EFI as well. It's also possible the multiboot1 module would work as well under EFI, looking at the code. I'd definitely appreciate some guidance on this for EFI, and if anyone has hardware, the testing would be helpful.
