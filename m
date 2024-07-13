From: "philiptaron" <philiptaron@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/7] systemd: 255.9 -> 256.2
Date: Sat, 13 Jul 2024 19:37:32 +0000
Message-ID: <307068.rc1676904750@nixpkgs.nixlore.dev>
In-Reply-To: <307068.patch.d4a80b6d0c51@nixpkgs.nixlore.dev>
References: <307068@nixpkgs.nixlore.dev> <307068.patch.d4a80b6d0c51@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/307068#discussion_r1676904750
X-GitHub-Login: philiptaron
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/system/boot/systemd.nix b/nixos/modules/system/boot/systemd.nix
> @@ -37,6 +37,8 @@ let
>        "cryptsetup.target"
>        "cryptsetup-pre.target"
>        "remote-cryptsetup.target"
> +    ] ++ optionals cfg.package.withTpm2Tss [
> +      "tpm2.target"

[tpm2.target](https://www.freedesktop.org/software/systemd/man/latest/systemd.special.html#tpm2.target)

> This target is started automatically if a TPM2 device is discovered, either by the OS or by the firmware. It acts as synchronization point for services that require TPM2 device access. The target unit is enqueued by systemd-tpm2-generator(8) if it detects that the firmware has discovered a TPM2 device but the OS kernel has not activated a driver for it yet. It is also pulled in whenever systemd-udevd.service(8) discovers a TPM2 device. The target unit is ordered after the /dev/tpmrm0 device node, so that it only becomes active once the TPM2 device is actually accessible. Early boot programs that intend to access the TPM2 device should hence order themselves after this target unit, but not pull it in.
> 
> Added in version 256.
