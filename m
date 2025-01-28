From: "Pandapip1" <Pandapip1@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] nixos/rtl-sdr: modernize
Date: Tue, 28 Jan 2025 19:13:13 +0000
Message-ID: <377612.rc1932723678@nixpkgs.nixlore.dev>
In-Reply-To: <377612.patch.572d780fbe2d@nixpkgs.nixlore.dev>
References: <377612@nixpkgs.nixlore.dev> <377612.patch.572d780fbe2d@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/377612#discussion_r1932723678
X-GitHub-Login: Pandapip1
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/hardware/rtl-sdr.nix b/nixos/modules/hardware/rtl-sdr.nix
> @@ -27,7 +28,10 @@ in
>        "e4000"
>        "rtl2832"
>      ];
> -    services.udev.packages = [ pkgs.rtl-sdr ];
> +    services.udev.packages = [ cfg.package ];
> +    environment.systemPackages = [ cfg.package ];

The `rtl-sdr` package has useful CLI utilities for debugging
