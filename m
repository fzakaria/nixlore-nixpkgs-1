From: "kylechui" <kylechui@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/logiops: init
Date: Sat, 10 Feb 2024 22:19:32 +0000
Message-ID: <287399.rc1485326616@nixpkgs.nixlore.dev>
In-Reply-To: <287399.rc1485118796@nixpkgs.nixlore.dev>
References: <287399@nixpkgs.nixlore.dev> <287399.rc1485118796@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/287399#discussion_r1485326616
X-GitHub-Login: kylechui
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/hardware/logiops.nix b/nixos/modules/services/hardware/logiops.nix
> @@ -0,0 +1,164 @@
> [...]
> +          "/dev/hidraw3 rw"
> +          "/dev/hidraw4 rw"
> +          "/dev/hidraw5 rw"
> +          "/dev/hidraw6 rw"
> +          "/dev/hidraw7 rw"
> +          "/dev/hidraw8 rw"
> +          "/dev/hidraw9 rw"
> +        ];

Sorry, I'm not quite sure I understand how this could break someone's setup. As far as I can tell, the [`hid_logitech_hidpp` kernel module](https://github.com/torvalds/linux/blob/master/drivers/hid/hid-logitech-hidpp.c) only uses the `hidraw` devices.
