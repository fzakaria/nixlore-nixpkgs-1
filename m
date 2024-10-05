From: "arianvp" <arianvp@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Build failure: linux-rpi-6.6.31-stable_20240529-modules-shrunk
Date: Sat, 05 Oct 2024 09:26:21 +0000
Message-ID: <344963.c2394994876@nixpkgs.nixlore.dev>
In-Reply-To: <344963@nixpkgs.nixlore.dev>
References: <344963@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/344963#issuecomment-2394994876
X-GitHub-Login: arianvp
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Raspberry pi actually supports  TPM just not over CRB:

https://github.com/raspberrypi/linux/blob/rpi-6.6.y/arch/arm64/configs/bcm2711_defconfig#L714-L716


The linked fix doesn't really fix anything for this specific issue. If people want to use systemd-initrd they will run into this problem again. Also makes this issue blocking the move to systemd-initrd by default.

We should make sure that the `tpm-crb` module is not loaded on raspberry pi.

I guess we need to make this check more precise:

https://github.com/NixOS/nixpkgs/blob/3e90d5a2bc26bbaf612514cb3c35891a8a110e34/nixos/modules/system/boot/systemd/tpm2.nix#L69-L71
