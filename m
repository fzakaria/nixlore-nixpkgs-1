From: "amarshall" <amarshall@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/usbmuxd: Fix incorrect pkg for udevadm
Date: Mon, 20 Nov 2023 21:42:37 +0000
Message-ID: <268813.rc1399779942@nixpkgs.nixlore.dev>
In-Reply-To: <268813.patch.a0c903ccc320@nixpkgs.nixlore.dev>
References: <268813@nixpkgs.nixlore.dev> <268813.patch.a0c903ccc320@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/268813#discussion_r1399779942
X-GitHub-Login: amarshall
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/hardware/usbmuxd.nix b/nixos/modules/services/hardware/usbmuxd.nix
> @@ -77,7 +77,7 @@ in
>        serviceConfig = {
>          # Trigger the udev rule manually. This doesn't require replugging the
>          # device when first enabling the option to get it to work
> -        ExecStartPre = "${pkgs.udev}/bin/udevadm trigger -s usb -a idVendor=${apple}";
> +        ExecStartPre = "${pkgs.systemdMinimal}/bin/udevadm trigger -s usb -a idVendor=${apple}";

Or maybe just `systemd`? Not sure which would be preferred in this context.
