From: "h7x4" <h7x4@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/logiops: init
Date: Sat, 10 Feb 2024 13:55:06 +0000
Message-ID: <287399.rc1485118796@nixpkgs.nixlore.dev>
In-Reply-To: <287399.patch.14d265d20e3d@nixpkgs.nixlore.dev>
References: <287399@nixpkgs.nixlore.dev> <287399.patch.14d265d20e3d@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/287399#discussion_r1485118796
X-GitHub-Login: h7x4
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

This seems like it could break someones setup if they happened to have lots and lots of IO devices. Maybe it would be more reasonable to let the service have unrestricted access to devices, and rather accept the somewhat lower `systemd-analyze` score?
