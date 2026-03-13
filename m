From: "Brensom" <Brensom@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Printer problem with hplipWithPlugin (HP Laserjet 1020)
Date: Fri, 13 Mar 2026 13:43:08 +0000
Message-ID: <277377.c4055153750@nixpkgs.nixlore.dev>
In-Reply-To: <277377@nixpkgs.nixlore.dev>
References: <277377@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/277377#issuecomment-4055153750
X-GitHub-Login: Brensom
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@bernborgess 

The error in `setupdialog.py` is indeed a bug in the HPLIP installer's UI, but fixing it won't solve the problem for the HP LaserJet 1020 on NixOS. Here is why this is related to `foo2zjs` and why `hplip` is a dead end here:

1. **The "Plugin" Trap:** The HP 1020 is a "host-based" printer that requires a proprietary binary plugin (firmware) to be uploaded every time it powers on. `hplip` tries to install this plugin into `/usr/share/hplip/` or similar paths, which is impossible in NixOS because the `/nix/store` is a **read-only** filesystem. Even with `hplipWithPlugin`, the internal logic of `hp-setup` often fails to correctly link the plugin to the device node in this environment.
2. **Why `foo2zjs`?** Since `hplip` fundamentally clashes with the NixOS architecture for "firmware-required" printers, `foo2zjs` is the standard open-source alternative. It doesn't rely on the heavy HP software stack. Instead, it uses a simple tool (`arm2hpdl`) to convert the firmware into a format the printer understands and sends it directly to the USB device.
3. **Kernel/USB Conflict:** On newer kernels (like 6.18+), the `usblp` module often "grabs" the printer before HPLIP can, leading to `Resource temporarily unavailable` errors. `foo2zjs` is much easier to script around—you can simply `cat` the firmware to `/dev/usb/lp0`, which is a far more reliable method in NixOS than fighting with `hp-setup`.

**Summary:** The `hp-sendfax` error you see is just the first hurdle. If you bypass it, you will immediately hit the "Read-only file system" or "missing plugin" wall. Moving to a custom `foo2zjs` setup or an external Print Server is the only way to get a stable, long-term solution for this specific 2004-era hardware.
