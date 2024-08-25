From: "CertainLach" <CertainLach@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] nixos/xen: refactor dom0 configuration
Date: Sun, 25 Aug 2024 11:40:20 +0000
Message-ID: <324911.rc1730315621@nixpkgs.nixlore.dev>
In-Reply-To: <324911.patch.9e5f77a3e27f@nixpkgs.nixlore.dev>
References: <324911@nixpkgs.nixlore.dev> <324911.patch.9e5f77a3e27f@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/324911#discussion_r1730315621
X-GitHub-Login: CertainLach
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/virtualisation/xen-dom0.nix b/nixos/modules/virtualisation/xen-dom0.nix
> @@ -1,213 +1,912 @@
> [...]
> +        message = "Xen is currently not supported on ${pkgs.stdenv.hostPlatform.system}.";
> +      }
> +      {
> +        assertion = config.boot.loader.systemd-boot.enable;
> +        message = "Xen currently does not support EFI boot on bootloaders that are not systemd-boot.";
> +      }
> +      {
> +        assertion = if config.boot.loader.grub.enable then if config.boot.loader.grub.enableEfi then true else false else true;

```suggestion
        assertion = config.boot.loader.grub.enable -> config.boot.loader.grub.enableEfi;
```
