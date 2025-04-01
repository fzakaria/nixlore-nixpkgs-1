From: "lzcunt" <lzcunt@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: nixos/systemd-boot: should have option to not write a random seed to the ESP
Date: Tue, 01 Apr 2025 17:22:56 +0000
Message-ID: <394739.c2770131754@nixpkgs.nixlore.dev>
In-Reply-To: <394739@nixpkgs.nixlore.dev>
References: <394739@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/394739#issuecomment-2770131754
X-GitHub-Login: lzcunt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I believe this issue is invalid.

Neither the kernel nor systemd reads the random seed from disk. systemd-boot uses the random seed in the ESP to generate 2 new seeds, one to be passed to the booted system and one to be written to the disk to be used on the next boot. The actual random seed is passed through EFI configuration table entries. There is also the LoaderSystemToken which is set and persisted in NVRAM through EFI variables. This is intended. systemd-boot can't read the random seed from elsewhere and making systemd use the random seed in /var (which may be encrypted or on a different partition) may be too late to actually help with filling the entropy pool. In fact, by default systemd does not grant ANY credit to the random seed file in /var, because it is often copied across machines through "golden images". It is safe to grant credits to it *manually* if the user can confirm it wasn't copied from elsewhere but we can't assume that. The systemd-boot random seed mechanism is the safest and preferred option here. Because the bootloader overwrites the random seed on disk before booting the kernel, the visible random seed is to be used *on the next boot*. The hashing algorithms used in this mechanism are irreversible so it's not possible to reverse the random seed on disk to get the current boot's random seed, and even if it was possible to do that it is likely not the sole entropy source -- at least interrupt noise should be introduced to the running system.

`/boot` shouldn't be world-accessible, that's true.
