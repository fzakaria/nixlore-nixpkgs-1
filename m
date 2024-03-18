From: "lopsided98" <lopsided98@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] nixos: Support systemd-gpt-auto-root
Date: Mon, 18 Mar 2024 23:54:05 +0000
Message-ID: <282022.rc1529476096@nixpkgs.nixlore.dev>
In-Reply-To: <282022.patch.f1731f2e28ea@nixpkgs.nixlore.dev>
References: <282022@nixpkgs.nixlore.dev> <282022.patch.f1731f2e28ea@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/282022#discussion_r1529476096
X-GitHub-Login: lopsided98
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

Shouldn't this be conditional on `cfg.root == "gpt-auto"`? I don't see why this feature should add kernel modules for users who don't enable it. Adding it is problematic for me because it doesn't exist on armv6l.
