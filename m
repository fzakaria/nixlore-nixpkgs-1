From: "kevinmehall" <kevinmehall@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/libvirtd: Make all OVMF images from QEMU package available
Date: Thu, 31 Jul 2025 06:10:03 +0000
Message-ID: <421549.rc2244438413@nixpkgs.nixlore.dev>
In-Reply-To: <421549.rc2243473863@nixpkgs.nixlore.dev>
References: <421549@nixpkgs.nixlore.dev> <421549.rc2243473863@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/421549#discussion_r2244438413
X-GitHub-Login: kevinmehall
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/virtualisation/libvirtd.nix b/nixos/modules/virtualisation/libvirtd.nix
> @@ -469,20 +460,12 @@ in
> [...]
> -          ''
> -        )}
> +        # Symlink to OVMF firmware code and variable template images distributed with QEMU
> +        cp -sfv $(
> +          ${pkgs.jq}/bin/jq -rs \
> +            '[.[] | .mapping.executable.filename, .mapping."nvram-template".filename] | unique | .[]' \
> +          ${cfg.qemu.package}/share/qemu/firmware/* \
> +        ) /run/${dirName}/nix-ovmf

Removing `firmware="efi"` resulted in "Error changing VM configuration: cannot use feature-based firmware autoselection when firmware autoselection is disabled". Also had to remove the
```
<firmware>
  <feature enabled="no" name="enrolled-keys"/>
  <feature enabled="yes" name="secure-boot"/>
</firmware>
```
block, and that worked (seemingly still booting with EFI). So yes, I've successfully made it so this will be a breaking change for me, but I'll still applaud if it's merged.
