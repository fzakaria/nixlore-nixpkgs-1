From: "ElvishJerricco" <ElvishJerricco@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Add DHCP option for systemd-initrd networking
Date: Mon, 18 Dec 2023 15:47:50 +0000
Message-ID: <274997.c1860864074@nixpkgs.nixlore.dev>
In-Reply-To: <274997@nixpkgs.nixlore.dev>
References: <274997@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/274997#issuecomment-1860864074
X-GitHub-Login: ElvishJerricco
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This is already a thing. If you have `networking.useDHCP = true` and `boot.initrd.network.enable = true`, then it will do like stage 2 does and auto-configure interfaces with DHCP. In fact, it's *literally* the same code.

https://github.com/NixOS/nixpkgs/blob/552363205713fb589dde224a9e6f833a369c5bba/nixos/modules/tasks/network-interfaces-systemd.nix#L202-L208

https://github.com/NixOS/nixpkgs/blob/552363205713fb589dde224a9e6f833a369c5bba/nixos/modules/tasks/network-interfaces-systemd.nix#L235-L240

Note the difference between `boot.initrd.network.enable` and `boot.initrd.systemd.network.enable`. The former is more akin to `networking.useNetworkd` while the latter is more akin to `systemd.network.enable`. That is, `boot.initrd.network.enable` is meant to enable default network configuration, while `boot.initrd.systemd.network.enable` is meant to enable exact configuration.
