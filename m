From: "SigmaSquadron" <SigmaSquadron@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] nixos/xen: refactor dom0 configuration
Date: Tue, 17 Sep 2024 21:16:09 +0000
Message-ID: <324911.rc1764025875@nixpkgs.nixlore.dev>
In-Reply-To: <324911.rc1764008592@nixpkgs.nixlore.dev>
References: <324911@nixpkgs.nixlore.dev> <324911.rc1764008592@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/324911#discussion_r1764025875
X-GitHub-Login: SigmaSquadron
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/virtualisation/xen-dom0.nix b/nixos/modules/virtualisation/xen-dom0.nix
> @@ -157,354 +299,593 @@ in
> [...]
> -        assertion = config.boot.loader.grub.enable && (config.boot.loader.grub.efiSupport == false);
> -        message = "Xen currently does not support EFI boot";
> +        assertion = config.boot.loader.systemd-boot.enable || (config.boot ? lanzaboote) && config.boot.lanzaboote.enable;
> +        message = "Xen currently does not support EFI boot on bootloaders that are not systemd-boot or Lanzaboote.";
> +      }
> +      {
> +        assertion = config.boot.loader.grub.enable -> !config.boot.loader.grub.enableEfi;
> +        message = "Booting Xen on legacy BIOS systems has been deprecated.";

I believe using `enable -> enableEfi;` would cause the following results to happen:

`!enable || enableEfi` [(Nix Manual)](https://nix.dev/manual/nix/2.24/language/operators#logical-implication)


| `enable = false` `enableEfi = false` | `enable = true` `enableEfi = false` | `enable = false` `enableEfi = true` | `enable = true` `enableEfi = true` |
| ------------- | ------------- | ------------- | ------------- |
| `true` | `false` | `true` | `true`  |
| This is correct | This is correct | This is correct | **This is incorrect** |

While the current implementation, `!enable || !enableEfi`, would output the following:

| `enable = false` `enableEfi = false` | `enable = true` `enableEfi = false` | `enable = false` `enableEfi = true` | `enable = true` `enableEfi = true` |
| ------------- | ------------- | ------------- | ------------- |
| `true` | `true` | `true` | `false`  |
| This is correct | **This is incorrect** | This is correct | This is correct |

Both are bad. I'm not sure `->` is the best operator to use here.
