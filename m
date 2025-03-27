From: "digitalrane" <digitalrane@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] Add Xen multiboot kernel to bootspec and package, refactor boot options, add xen bootspec support to Limine
Date: Thu, 27 Mar 2025 22:14:13 +0000
Message-ID: <393287.rc2017664154@nixpkgs.nixlore.dev>
In-Reply-To: <393287.rc2016826492@nixpkgs.nixlore.dev>
References: <393287@nixpkgs.nixlore.dev> <393287.rc2016826492@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/393287#discussion_r2017664154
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

Specifically, using multiboot2 under BIOS booting (the only thing I was able to test), produces this message:
`multiboot2: required EFI AMD64 entry tag is unsupported and no alternative entry was found`
