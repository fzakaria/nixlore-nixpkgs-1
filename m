From: "bobrippling" <bobrippling@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Failing to boot on Raspberry Pi 3 from nixos-sd-image-24.11pre664135.5e0ca22929f3-aarch64-linux.img.zst
Date: Thu, 15 Aug 2024 16:54:43 +0000
Message-ID: <333865.c2291713475@nixpkgs.nixlore.dev>
In-Reply-To: <333865@nixpkgs.nixlore.dev>
References: <333865@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/333865#issuecomment-2291713475
X-GitHub-Login: bobrippling
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> A Raspberry Pi 4B booted just fine for me without issue, at least prior to my proposed change. I strongly doubt that the fix would affect other hardware, but I'm building a disk image just as I'm writing this to make sure.

Ah yes - I wasn't very clear, I'm curious about if you saw any other error than the rainbow screen

----

> Please elaborate.

I see the boot process making it to u-boot, which then bails out with:

```
ERROR: Did not find a cmdline Flattened Device Tree
```
after having loaded the kernel and initrd.

This error happens for each kernel I have installed, then u-boot falls back to a network boot (which I don't have setup). Unfortunately I didn't see this before as I boot the pi headlessly, so it kept falling back to an old, good kernel, until that kernel got dropped by an update
