From: "philiptaron" <philiptaron@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] nixos: Support systemd-gpt-auto-root
Date: Sat, 20 Jan 2024 00:26:22 +0000
Message-ID: <282022.rc1460077692@nixpkgs.nixlore.dev>
In-Reply-To: <282022.patch.f1731f2e28ea@nixpkgs.nixlore.dev>
References: <282022@nixpkgs.nixlore.dev> <282022.patch.f1731f2e28ea@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/282022#discussion_r1460077692
X-GitHub-Login: philiptaron
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/system/boot/systemd/initrd.nix b/nixos/modules/system/boot/systemd/initrd.nix
> @@ -371,7 +371,8 @@ in {
>        "autofs"
>        # systemd-cryptenroll
>      ] ++ lib.optional cfg.enableTpm2 "tpm-tis"
> -    ++ lib.optional (cfg.enableTpm2 && !(pkgs.stdenv.hostPlatform.isRiscV64 || pkgs.stdenv.hostPlatform.isArmv7)) "tpm-crb";
> +    ++ lib.optional (cfg.enableTpm2 && !(pkgs.stdenv.hostPlatform.isRiscV64 || pkgs.stdenv.hostPlatform.isArmv7)) "tpm-crb"
> +    ++ lib.optional cfg.package.withEfi "efivarfs";

I use [`fs-efivarfs`](https://github.com/philiptaron/nix-config/blob/lex/boot.nix#L44) so I don't know if this actually worked.
