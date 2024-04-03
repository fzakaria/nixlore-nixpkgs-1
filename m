From: "mlyxshi" <mlyxshi@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] add systemd-resolved when `boot.initrd.systemd.network` is enabled
Date: Wed, 03 Apr 2024 07:20:00 +0000
Message-ID: <301142.c2033742277@nixpkgs.nixlore.dev>
In-Reply-To: <301142@nixpkgs.nixlore.dev>
References: <301142@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/301142#issuecomment-2033742277
X-GitHub-Login: mlyxshi
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> I think you missed the line that includes the resolved config file in the initrd as well, so that we get the same config as what we have in stage 2.
> 
> https://github.com/ElvishJerricco/stage1-tpm-tailscale/blob/main/initrd-tailscale.nix#L37

For personal project, defining stage1 resolved config file as same as stage 2 is convenient.
However, as you can see in https://github.com/NixOS/nixpkgs/blob/master/nixos/modules/system/boot/networkd.nix#L2990, in initrd `/etc/systemd/networkd.conf` is defined by `boot.initrd.systemd.network.config` not stage 2 config.

Actually, the default `systemd-resolved` configuration is enough for most cases, people really care about resolved configuration should config it via `boot.initrd.systemd.contents"/etc/systemd/resolved.conf".text = ""`
I think we need to implement something like `boot.initrd.systemd.resolved.config` in another pr.
