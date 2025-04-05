From: "CertainLach" <CertainLach@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] Add Xen multiboot kernel to bootspec and package, refactor boot options, add xen bootspec support to Limine
Date: Sat, 05 Apr 2025 18:53:57 +0000
Message-ID: <393287.rc2029945749@nixpkgs.nixlore.dev>
In-Reply-To: <393287.rc2029939128@nixpkgs.nixlore.dev>
References: <393287@nixpkgs.nixlore.dev> <393287.rc2029939128@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/393287#discussion_r2029945749
X-GitHub-Login: CertainLach
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/virtualisation/xen-dom0.nix b/nixos/modules/virtualisation/xen-dom0.nix
> @@ -692,17 +748,19 @@ in
> [...]
>        # Xen Bootspec extension. This extension allows NixOS bootloaders to
> -      # fetch the `xen.efi` path and access the `cfg.bootParams` option.
> +      # fetch the dom0 kernel paths and access the `cfg.boot.params` option.
>        bootspec.extensions = {
>          "org.xenproject.bootspec.v1" = {
> -          xen = cfg.efi.path;
> -          xenParams = cfg.bootParams;
> +          efiPath = cfg.boot.efi.path;

Also, when switching to older generation, older bootloader installation script is unable to create xen entry for the new generations, because they don't have the `xen` field.
