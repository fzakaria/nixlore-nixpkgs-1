From: "Majiir" <Majiir@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Build failure: linux-rpi-6.6.31-stable_20240529-modules-shrunk
Date: Mon, 30 Sep 2024 14:24:42 +0000
Message-ID: <344963.c2383361782@nixpkgs.nixlore.dev>
In-Reply-To: <344963@nixpkgs.nixlore.dev>
References: <344963@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/344963#issuecomment-2383361782
X-GitHub-Login: Majiir
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The issue occurs even when `boot.initrd.systemd.enable` is `false`. I don't think it should be necessary to configure `enableTpm2` when `enable` isn't configured.

I think the fix is for [`tpm2.nix`](https://github.com/NixOS/nixpkgs/blob/4cffff1c550aef6792a8c746e5a965bfa86af34f/nixos/modules/system/boot/systemd/tpm2.nix#L41) to check `boot.initrd.systemd.enable` in addition to the `tpm2` config.
