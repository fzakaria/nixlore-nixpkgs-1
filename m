From: "ElvishJerricco" <ElvishJerricco@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] nixos: Support systemd-gpt-auto-root
Date: Tue, 19 Mar 2024 00:10:00 +0000
Message-ID: <282022.rc1529489785@nixpkgs.nixlore.dev>
In-Reply-To: <282022.rc1529476096@nixpkgs.nixlore.dev>
References: <282022@nixpkgs.nixlore.dev> <282022.rc1529476096@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/282022#discussion_r1529489785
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

@lopsided98 `efivarfs` is useful for a few features, notably including hibernation. I'd rather disable it on platforms that don't support it than require it to be explicitly enabled.

If `efivarfs` doesn't exist on a platform, then I'm surprised we build systemd with `withEfi = true`. Maybe that's the change we should make?
