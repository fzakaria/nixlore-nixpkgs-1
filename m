From: "AndersonTorres" <AndersonTorres@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] xen: use SeaBIOS' `passthru.firmware` attribute
Date: Mon, 30 Sep 2024 02:29:31 +0000
Message-ID: <345324.c2381884097@nixpkgs.nixlore.dev>
In-Reply-To: <345324@nixpkgs.nixlore.dev>
References: <345324@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/345324#issuecomment-2381884097
X-GitHub-Login: AndersonTorres
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

By reading the Makefile from SeaBIOS project I found this:

https://github.com/coreboot/seabios/blob/2424e4c04aa30d90e85073ea41d18a7845460783/Makefile#L98

```make
target-y :=
target-$(CONFIG_QEMU) += $(OUT)bios.bin
target-$(CONFIG_CSM) += $(OUT)Csm16.bin
target-$(CONFIG_COREBOOT) += $(OUT)bios.bin.elf
target-$(CONFIG_BUILD_VGABIOS) += $(OUT)vgabios.bin

all: $(target-y)
```

In other words, it can build at least four different files, possibly at the same time.
So I think the better idea is to create split packages, one for each blob.
I will do it asap.
