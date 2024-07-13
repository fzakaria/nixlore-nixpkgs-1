From: "philiptaron" <philiptaron@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/7] systemd: 255.9 -> 256.2
Date: Sat, 13 Jul 2024 19:48:33 +0000
Message-ID: <307068.rc1676921718@nixpkgs.nixlore.dev>
In-Reply-To: <307068.patch.d4a80b6d0c51@nixpkgs.nixlore.dev>
References: <307068@nixpkgs.nixlore.dev> <307068.patch.d4a80b6d0c51@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/307068#discussion_r1676921718
X-GitHub-Login: philiptaron
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/system/boot/systemd.nix b/nixos/modules/system/boot/systemd.nix
> @@ -158,6 +171,7 @@ let
>      ] ++ optionals cfg.package.withHostnamed [
>        "dbus-org.freedesktop.hostname1.service"
>        "systemd-hostnamed.service"
> +      "systemd-hostnamed.socket"

From the release notes:

> systemd-hostnamed now exposes the machine ID and boot ID via D-Bus. It also exposes the hosts AF_VSOCK CID, if available.
>
> systemd-hostnamed now provides a basic Varlink interface.
>
> systemd-hostnamed exports the full data in os-release(5) and machine-info(5) via D-Bus and Varlink.
> 
> hostnamectl now shows the system's product UUID and hardware serial number if known.

Source is https://raw.githubusercontent.com/systemd/systemd/main/units/systemd-hostnamed.socket
