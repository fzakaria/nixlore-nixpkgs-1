From: "lilyinstarlight" <lilyinstarlight@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] fwupd: 1.9.11 -> 1.9.12
Date: Sat, 09 Mar 2024 17:43:14 +0000
Message-ID: <283568.rc1518632455@nixpkgs.nixlore.dev>
In-Reply-To: <283568.patch.28ea07d4e33c@nixpkgs.nixlore.dev>
References: <283568@nixpkgs.nixlore.dev> <283568.patch.28ea07d4e33c@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/283568#discussion_r1518632455
X-GitHub-Login: lilyinstarlight
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/hardware/fwupd.nix b/nixos/modules/services/hardware/fwupd.nix
> @@ -16,6 +16,7 @@ let
>      "fwupd/fwupd.conf" = {
>        source = format.generate "fwupd.conf" {
>          fwupd = cfg.daemonSettings;
> +      } // lib.optionalAttrs (lib.length (lib.attrNames cfg.uefiCapsuleSettings) != 0) {

This silently breaks uefiCapsuleSettings entirely because of operator precedence, since it gets eval'd the same as:

```nix
      source = (format.generate "fwupd.conf" {
        fwupd = cfg.daemonSettings;
      }) // lib.optionalAttrs (lib.length (lib.attrNames cfg.uefiCapsuleSettings) != 0) {
        uefi_capsule = cfg.uefiCapsuleSettings;
      };
```

instead of the intended:

```nix
      source = format.generate "fwupd.conf" ({
        fwupd = cfg.daemonSettings;
      } // lib.optionalAttrs (lib.length (lib.attrNames cfg.uefiCapsuleSettings) != 0) {
        uefi_capsule = cfg.uefiCapsuleSettings;
      });
```

I'm preparing a PR to fix it now
