From: "ElvishJerricco" <ElvishJerricco@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Raspberry 4 boot fails with rpi4 kernel, systemd-boot, UEFI
Date: Wed, 23 Oct 2024 17:24:08 +0000
Message-ID: <350689.c2432938712@nixpkgs.nixlore.dev>
In-Reply-To: <350689@nixpkgs.nixlore.dev>
References: <350689@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/350689#issuecomment-2432938712
X-GitHub-Login: ElvishJerricco
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

How are you booting the RPi4 with UEFI? That's not a standard part of the pi and there's multiple ways to do it, so it's a relevant detail.

Though whenever you see no output following `EFI stub: Exiting boot services...`, it usually means it is actually booting fine but the kernel just isn't using the right console. So try to e.g. connect to it over ssh or something, and/or use a `console=` kernel param to get it to output to the right console.
