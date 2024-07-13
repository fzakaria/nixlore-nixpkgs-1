From: "philiptaron" <philiptaron@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/7] systemd: 255.9 -> 256.2
Date: Sat, 13 Jul 2024 19:47:05 +0000
Message-ID: <307068.rc1676919938@nixpkgs.nixlore.dev>
In-Reply-To: <307068.patch.d4a80b6d0c51@nixpkgs.nixlore.dev>
References: <307068@nixpkgs.nixlore.dev> <307068.patch.d4a80b6d0c51@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/307068#discussion_r1676919938
X-GitHub-Login: philiptaron
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/system/boot/systemd.nix b/nixos/modules/system/boot/systemd.nix
> @@ -136,6 +139,16 @@ let
> [...]
> +      # Varlink APIs
> +      "systemd-bootctl@.service"
> +      "systemd-bootctl.socket"
> +      "systemd-creds@.service"
> +      "systemd-creds.socket"
> +    ] ++ lib.optional cfg.package.withTpm2Tss [
> +      "systemd-pcrlock@.service"
> +      "systemd-pcrlock.socket"

Main docs are https://www.freedesktop.org/software/systemd/man/latest/systemd-pcrlock.html

Source is [systemd-pcrlock@.service](https://raw.githubusercontent.com/systemd/systemd/main/units/systemd-pcrlock%40.service.in) and [systemd-pcrlock.socket](https://raw.githubusercontent.com/systemd/systemd/main/units/systemd-pcrlock.socket).
