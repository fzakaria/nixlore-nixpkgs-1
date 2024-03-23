From: "milas" <milas@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] New option to apply device tree overlays at runtime.
Date: Sat, 23 Mar 2024 19:16:50 +0000
Message-ID: <292530.r1956424036@nixpkgs.nixlore.dev>
In-Reply-To: <292530@nixpkgs.nixlore.dev>
References: <292530@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/292530#pullrequestreview-1956424036
X-GitHub-Login: milas
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Approved.

I've tested this out on an ARM64 device using device tree, and it works great for me 👍🏻 

The only trouble I ran into, which perhaps could be covered in the `runtimeOverlays` description is that the `.dtbo` file needs to be matched by the `filter` pattern.

My SBC is the Radxa Rock 5A, so I originally had:
```nix
# 💥 overlay will not be copied to `/boot/nixos/...-dtbs-filtered/
hardware.deviceTree.filter = "*rock-5a*.dtb";
```
changing it to ⬇️ fixed things:
```nix
# .dtb* to match .dtb for board and .dtbo for overlays
hardware.deviceTree.filter = "*rock-5a*.dtb*";
```
(`s/dtb/dtb*`)

Thanks for this! It saved me since I wasn't able to get `deviceTree.overlays` working.

Reviewed-by: milas <milas@users.noreply.github.com>
