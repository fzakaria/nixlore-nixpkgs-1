From: "ElvishJerricco" <ElvishJerricco@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] nixos: Support systemd-gpt-auto-root
Date: Tue, 19 Mar 2024 02:37:53 +0000
Message-ID: <282022.rc1529608557@nixpkgs.nixlore.dev>
In-Reply-To: <282022.rc1529476096@nixpkgs.nixlore.dev>
References: <282022@nixpkgs.nixlore.dev> <282022.rc1529476096@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/282022#discussion_r1529608557
X-GitHub-Login: ElvishJerricco
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/system/boot/systemd/initrd.nix b/nixos/modules/system/boot/systemd/initrd.nix
> @@ -371,7 +389,12 @@ in {
>        "autofs"
>        # systemd-cryptenroll
>      ] ++ lib.optional cfg.enableTpm2 "tpm-tis"
> -    ++ lib.optional (cfg.enableTpm2 && !(pkgs.stdenv.hostPlatform.isRiscV64 || pkgs.stdenv.hostPlatform.isArmv7)) "tpm-crb";
> +    ++ lib.optional (cfg.enableTpm2 && !(pkgs.stdenv.hostPlatform.isRiscV64 || pkgs.stdenv.hostPlatform.isArmv7)) "tpm-crb"
> +    ++ lib.optional cfg.package.withEfi "efivarfs";

@lopsided98

1. You don't have to rebuild the world to override systemd. You can just set `systemd.package = pkgs.systemd.override { withEfi = false; };`
2. Hibernation isn't really something we have a module for. It's just something *systemd is able to do*. So simply having `systemctl` means a user is able to attempt to hibernate.

We could have an option like `boot.initrd.systemd.efiSupport` with a default of `cfg.package.withEfi` so that it can be reasonably overridden. I still think this is wrong, however. Ideally, a system that doesn't have EFI should have `systemd.package` set to a systemd override with EFI disabled.

Alternatively, we could have a new option like `boot.initrd.optionalKernelModules` which lists modules that should be included *if the kernel build has them*. This would be helpful in other situations as well. Like the `all-hardware.nix` profile breaks when you build with the RPi kernel, since it disables many of the modules that `all-hardware.nix` has in `availableKernelModules`.
