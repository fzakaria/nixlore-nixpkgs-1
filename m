From: "ramonacat" <ramonacat@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: No /dev/spidev0.0 after enabling device tree overlay on raspberry pi 4
Date: Thu, 23 Nov 2023 08:40:07 +0000
Message-ID: <268713.c1823987827@nixpkgs.nixlore.dev>
In-Reply-To: <268713@nixpkgs.nixlore.dev>
References: <268713@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/268713#issuecomment-1823987827
X-GitHub-Login: ramonacat
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This seems to be another issue, about trying to access `/dev/mem`, I'm guessing the library you're using is trying to use `/dev/gpiomem`, which does not exist and falling back. I solved this by running a patched kernel (`boot.kernelPackages = pkgs.linuxPackages_rpi4;`) and adding some udev rules around the gpios: https://github.com/ramonacat/nix-configs/blob/main/machines/modules/ananas/hardware.nix#L99
