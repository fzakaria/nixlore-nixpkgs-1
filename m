From: "SigmaSquadron" <SigmaSquadron@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] Add Xen multiboot kernel to bootspec and package, refactor boot options, add xen bootspec support to Limine
Date: Wed, 26 Mar 2025 11:32:36 +0000
Message-ID: <393287.rc2013944792@nixpkgs.nixlore.dev>
In-Reply-To: <393287.patch.c0dcc49d242d@nixpkgs.nixlore.dev>
References: <393287@nixpkgs.nixlore.dev> <393287.patch.c0dcc49d242d@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/393287#discussion_r2013944792
X-GitHub-Login: SigmaSquadron
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/virtualisation/xen-dom0.nix b/nixos/modules/virtualisation/xen-dom0.nix
> @@ -146,6 +156,61 @@ in
> [...]
> +        "path"
> +      ]
> +      [
> +        "virtualisation"
> +        "xen"
> +        "efiBoot"
> +        "path"
> +      ]

```suggestion
      [
        "virtualisation"
        "xen"
        "boot"
        "efi"
        "path"
      ]
```
I really like the new `boot` tree of options, but having `boot`, `efiBoot` and `biosBoot` seems weird. Could you move them to `boot.efi` and `boot.bios` respectively?
