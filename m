From: "thefossguy" <thefossguy@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/stage-1: always include util-linux mount
Date: Mon, 03 Nov 2025 10:30:08 +0000
Message-ID: <414391.c3479849298@nixpkgs.nixlore.dev>
In-Reply-To: <414391@nixpkgs.nixlore.dev>
References: <414391@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/414391#issuecomment-3479849298
X-GitHub-Login: thefossguy
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I noticed that this breaks my setup of ZFS on root. The patch **is** good and yet reverting it resolves the issue for me. I haven't been able to dive deep and figure out why this is the case. Does anyone have insights for why it _might_ cause issues? The `sysroot.mount` systemd unit fails during stage-1.

My NixOS configuration is [here](https://codeberg.org/thefossguy/prathams-nixos/) and the hostname for machine with ZFS on root is `chaturvyas` (it is an aarch64 machine so you will not be able to test it on x86 without some extra qemu setup).
