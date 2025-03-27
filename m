From: "lzcunt" <lzcunt@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] Add Xen multiboot kernel to bootspec and package, refactor boot options, add xen bootspec support to Limine
Date: Thu, 27 Mar 2025 18:48:50 +0000
Message-ID: <393287.rc2017437924@nixpkgs.nixlore.dev>
In-Reply-To: <393287.patch.647c04f2e97a@nixpkgs.nixlore.dev>
References: <393287@nixpkgs.nixlore.dev> <393287.patch.647c04f2e97a@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/393287#discussion_r2017437924
X-GitHub-Login: lzcunt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/system/boot/loader/limine/limine-install.py b/nixos/modules/system/boot/loader/limine/limine-install.py
> @@ -113,6 +113,15 @@ def get_kernel_uri(kernel_path: str) -> str:
> [...]
> +@dataclass
> +class XenBootSpec:
> +    """Represent the bootspec extension for Xen dom0 kernels"""
> +
> +    xenEfi: str
> +    xenMultiboot: str
> +    xenVersion: str
> +    xenParams: List[str]

```suggestion
    efiPath: str
    multibootPath: str
    params: List[str]
    version: str
```
You updated the keys in the Xen bootspec but forgot to update the Limine install script, please update the rest of the script accordingly as this makes it not generate the Xen entries.
