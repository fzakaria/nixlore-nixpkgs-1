From: "roberth" <roberth@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/virtualization: add boolean option isVmVariant
Date: Sat, 19 Apr 2025 12:08:31 +0000
Message-ID: <399883.rc2051463618@nixpkgs.nixlore.dev>
In-Reply-To: <399883.patch.4f514098d8c6@nixpkgs.nixlore.dev>
References: <399883@nixpkgs.nixlore.dev> <399883.patch.4f514098d8c6@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/399883#discussion_r2051463618
X-GitHub-Login: roberth
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/virtualisation/build-vm.nix b/nixos/modules/virtualisation/build-vm.nix
> @@ -31,6 +31,17 @@ in
> [...]
>  
> +    virtualisation.isVmVariant = mkOption {
> +      type = lib.types.bool;
> +      default = false;
> +      example = true;
> +      description = ''
> +        This option is `true` if the machine configurations was produced by `nixos-rebuild build-vm`.
> +        Unlike {option}`virtualisation.vmVariant` this option can be used to specify inline and non-VM

Let's make this a bit more explicit.
```suggestion
        Unlike {option}`virtualisation.vmVariant`, where you can set definitions that are only for the VM, this option can be read from to make definitions conditional in the context being _not_ the VM variant.
```
