From: "bobby285271" <bobby285271@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] xfce.xfce4-sensors-plugin: Enable xnvctrl by default
Date: Mon, 03 Jun 2024 00:34:16 +0000
Message-ID: <316744.c2144085614@nixpkgs.nixlore.dev>
In-Reply-To: <316744@nixpkgs.nixlore.dev>
References: <316744@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/316744#issuecomment-2144085614
X-GitHub-Login: bobby285271
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I don't think we want to expose a new attribute for every package option. I am looking at [how libXNVCtrl is built](https://github.com/NixOS/nixpkgs/blob/0fc0a545f5efbc7dbc3bbd6a2ec8280bff01d73e/pkgs/os-specific/linux/nvidia-x11/settings.nix#L33) and [what license is used for libXNVCtrl](https://github.com/NVIDIA/nvidia-settings/commit/edcf9edad9f52f9b10e63d4480bbe88b22dde884) and I think you can just unconditionally enable this, without even adding an option for it. You can see [`monitor`](https://hydra.nixos.org/job/nixpkgs/trunk/monitor.x86_64-linux) for example which also uses libXNVCtrl, builds fine on hydra.

[Debian packaging](https://salsa.debian.org/xfce-team/goodies/xfce4-sensors-plugin/-/blob/36fe28380813d5f890e8614f8dfaf52f9683bbc9/debian/rules#L14) also have this enabled unconditionally.
