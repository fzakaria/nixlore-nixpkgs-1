From: "Brensom" <Brensom@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Printer problem with hplipWithPlugin (HP Laserjet 1020)
Date: Fri, 13 Mar 2026 13:20:11 +0000
Message-ID: <277377.c4055025032@nixpkgs.nixlore.dev>
In-Reply-To: <277377@nixpkgs.nixlore.dev>
References: <277377@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/277377#issuecomment-4055025032
X-GitHub-Login: Brensom
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Detailed workaround for HP LaserJet 1020 (firmware loading issues on NixOS)

I've been struggling with the HP LaserJet 1020 on NixOS (currently on 25.11, kernel 6.18.9) and I managed to solve the "paused printer / missing firmware" cycle. The core issue is that `hplipWithPlugin` cannot imperatively install the proprietary plugin into the read-only `/nix/store`. Furthermore, the current `foo2zjs` package in nixpkgs is broken as it lacks the necessary firmware files due to the original source site being frequently offline.

#### 1. The Root Cause
The HP 1020 is a **host-based** printer. It has no permanent firmware. Every time you power it on, you must send a specific firmware file (usually `sihp1020.dl`) to the device.

* **In NixOS:** The `hp-setup` tool fails with `OSError: [Errno 30] Read-only file system` because it tries to write the plugin to the store.
* **The Symptom:** `lsusb` identifies the printer correctly, but CUPS backends fail with `unable get_string_descriptor -7` or `unable to open device` because the printer is essentially "brainless" until the firmware is uploaded.

#### 2. The Solution (Custom Derivation)
Since standard packages fail, I created a local derivation that compiles `foo2zjs` and includes a specialized activation script.

**`pkgs/foo2zjs-hp1020/default.nix`**
```nix
{ lib, stdenv, clang, bc, ghostscript, foomatic-db, coreutils, cups, groff, makeWrapper, kmod }:

stdenv.mkDerivation rec {
  pname = "foo2zjs-hp1020";
  version = "local-stable";

  src = /path/to/your/foo2zjs/source; # Use a local copy or a reliable mirror

  nativeBuildInputs = [ clang bc ghostscript foomatic-db coreutils groff makeWrapper ];
  buildInputs = [ cups kmod ];

  postPatch = ''
    sed -i '1i #define _XOPEN_SOURCE 500\n#include <unistd.h>\n#include <strings.h>' icc2ps/cmsio1.c
  '';

  makeFlags = [ "CC=clang" "PREFIX=$(out)" ];

  installPhase = ''
    runHook preInstall
    mkdir -p $out/bin $out/share/foo2zjs/firmware $out/share/cups/model
    cp foo2zjs zjsdecode arm2hpdl usb_printerid foo2zjs-pstops foo2zjs-wrapper $out/bin/
    ./arm2hpdl sihp1020.img > $out/share/foo2zjs/firmware/sihp1020.dl
    cp PPD/HP-LaserJet_1020.ppd $out/share/cups/model/
    runHook postInstall
  '';

  postInstall = ''
    cp ${./scripts/hp1020-laserjet-run.sh} $out/bin/hp1020-laserjet-run
    chmod +x $out/bin/hp1020-laserjet-run
    substituteInPlace $out/bin/hp1020-laserjet-run \
      --subst-var-by firmware_path "$out/share/foo2zjs/firmware/sihp1020.dl" \
      --subst-var-by kmod "${kmod}" \
      --subst-var-by coreutils "${coreutils}" \
      --subst-var-by cups "${cups}"
  '';
}

```
#### 3. The Activation Script

The key is to force the `usblp` module to recognize the device, upload the firmware, and then resume the CUPS queue.

**`scripts/hp1020-laserjet-run.sh`**
```bash
#!/usr/bin/env bash
set -e

DEVICE="/dev/usb/lp0"
FIRMWARE="@firmware_path@"

# 1. Ensure the device node exists by reloading usblp
if [ ! -c "$DEVICE" ]; then
    @kmod@/bin/modprobe -r usblp 2>/dev/null || true
    sleep 0.5
    @kmod@/bin/modprobe usblp
    sleep 2
fi

# 2. Upload firmware (timeout is used because cat doesn't receive EOF from the printer)
@coreutils@/bin/timeout 3 @coreutils@/bin/cat "$FIRMWARE" > "$DEVICE" 2>/dev/null || true
sleep 2

# 3. Re-enable the queue in CUPS
@cups@/bin/cupsenable HP_LaserJet_1020 2>/dev/null || true
@cups@/bin/cupsaccept HP_LaserJet_1020 2>/dev/null || true

```
#### 4. Summary & Recommendations

Running this script results in a physical "click" from the printer, moving the status from "Paused" to "Idle".

**Advice for others:**

* **Avoid `hplip**` for the HP 1020 on NixOS; it is fundamentally incompatible with the read-only store architecture for this specific model.
* For a truly "set and forget" hardware solution, consider an **OpenWRT-based print server** (using `p910nd` and a hotplug script), which offloads the firmware loading entirely from the NixOS host.
