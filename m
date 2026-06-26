From: "Brensom" <Brensom@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Printer problem with hplipWithPlugin (HP Laserjet 1020)
Date: Fri, 26 Jun 2026 06:26:26 +0000
Message-ID: <277377.c4806925286@nixpkgs.nixlore.dev>
In-Reply-To: <277377@nixpkgs.nixlore.dev>
References: <277377@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/277377#issuecomment-4806925286
X-GitHub-Login: Brensom
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## Comprehensive Workaround for HP LaserJet 1020 on NixOS

After extensive debugging, I've documented a robust, long-term solution for the HP LaserJet 1020 (and similar host-based printers like 1018, 1102) on NixOS.

### The Core Problem

The HP LaserJet 1020 is a "host-based" printer with **no internal flash memory**. It requires a firmware file (`sihp1020.dl`, ~124 KB) to be uploaded to its RAM via USB **every single time** it is powered on.

**Why standard approaches fail on NixOS:**

1. **`hplipWithPlugin` is fundamentally incompatible** — It attempts to write the proprietary plugin to `/usr/share/hplip/` or `/var/lib/hp/`, which is impossible because `/nix/store` is strictly read-only.
2. **`foo2zjs` in nixpkgs is broken** — The package lacks the necessary firmware files because the original upstream site (`foo2zjs.rkkda.com`) has been dead/unreliable since 2021, and the nixpkgs package explicitly states "Still no firmware".
3. **`udev` + `systemd` automation is unreliable** — Attempting to automatically upload firmware via hotplug rules leads to race conditions (the service starts before `/dev/usb/lp0` is fully created) and fails due to USB autosuspend.

### The Solution: Local Derivation + Explicit Activation Script

Instead of fighting race conditions, I use a **KISS approach**: build `foo2zjs` locally from source with embedded firmware, and use a manual activation command. This survives kernel updates, CUPS updates, and NixOS upgrades.

#### 1. Local Package Structure
```text
pkgs/foo2zjs-hp1020/
├── default.nix           # Nix derivation
├── foo2zjs/              # Local copy of foo2zjs sources (from GitHub mirror)
│   ├── foo2zjs.c
│   ├── arm2hpdl.c        # Converts ARM firmware to HP DL format
│   ├── sihp1020.img      # Original ARM firmware binary
│   └── PPD/
│       └── HP-LaserJet_1020.ppd
└── scripts/
    └── hp1020-laserjet-run.sh
```
#### 2. The Derivation (`default.nix`)
```nix
{ lib, stdenv, clang, bc, ghostscript, foomatic-db, coreutils, cups, groff, makeWrapper, kmod }:

stdenv.mkDerivation rec {
  pname = "foo2zjs-hp1020";
  version = "local-stable";

  src = ./foo2zjs;  # Local copy from GitHub mirror: https://github.com/koenkooi/foo2zjs

  nativeBuildInputs = [ clang bc ghostscript foomatic-db coreutils groff makeWrapper ];
  buildInputs = [ cups kmod ];

  postPatch = ''
    # Fix compilation with modern compilers
    sed -i '1i #define _XOPEN_SOURCE 500\n#include <unistd.h>\n#include <strings.h>' icc2ps/cmsio1.c
  '';

  makeFlags = [ "CC=clang" "PREFIX=$(out)" ];

  installPhase = ''
    runHook preInstall
    
    mkdir -p $out/bin $out/share/foo2zjs/firmware $out/share/cups/model
    
    # Copy binaries
    cp foo2zjs zjsdecode arm2hpdl usb_printerid foo2zjs-pstops foo2zjs-wrapper $out/bin/
    
    # Convert firmware: ARM binary → HP DL format
    ./arm2hpdl sihp1020.img > $out/share/foo2zjs/firmware/sihp1020.dl
    
    # Copy PPD for CUPS
    cp PPD/HP-LaserJet_1020.ppd $out/share/cups/model/
    
    runHook postInstall
  '';

  postInstall = ''
    # Install activation script with hardcoded Nix store paths
    mkdir -p $out/bin
    cp ${./scripts/hp1020-laserjet-run.sh} $out/bin/hp1020-laserjet-run
    chmod +x $out/bin/hp1020-laserjet-run
    
    substituteInPlace $out/bin/hp1020-laserjet-run \
      --subst-var-by firmware_path "$out/share/foo2zjs/firmware/sihp1020.dl" \
      --subst-var-by kmod "${kmod}" \
      --subst-var-by coreutils "${coreutils}" \
      --subst-var-by cups "${cups}"
    
    # Wrap foo2zjs-wrapper with correct PATH
    wrapProgram $out/bin/foo2zjs-wrapper \
      --set SHARE "$out/share/foo2zjs" \
      --prefix PATH : "${lib.makeBinPath [ ghostscript coreutils foomatic-db ]}:$out/bin"
  '';

  meta = with lib; {
    description = "HP LaserJet 1020 driver with firmware activation script";
    platforms = platforms.linux;
  };
}
```
#### 3. The Activation Script (`hp1020-laserjet-run.sh`)
```bash
#!/usr/bin/env bash
set -e

DEVICE="/dev/usb/lp0"
FIRMWARE="@firmware_path@"

echo "[$(date +%T)] HP LaserJet 1020: Starting firmware upload..."

# Step 1: Ensure /dev/usb/lp0 exists by reloading usblp module
if [ ! -c "$DEVICE" ]; then
    echo "[$(date +%T)] Device not found, reloading usblp module..."
    @kmod@/bin/modprobe -r usblp 2>/dev/null || true
    sleep 0.5
    @kmod@/bin/modprobe usblp
    sleep 2
fi

# Step 2: Verify device node exists
if [ ! -c "$DEVICE" ]; then
    echo "[$(date +%T)] ERROR: $DEVICE not found. Is the printer powered on?"
    exit 1
fi

echo "[$(date +%T)] Device ready: $(ls -la $DEVICE | awk '{print $1, $10}')"

# Step 3: Upload firmware with timeout
# CRITICAL: The printer doesn't send EOF, so 'cat' would hang forever without timeout
echo "[$(date +%T)] Uploading firmware..."
@coreutils@/bin/timeout 3 @coreutils@/bin/cat "$FIRMWARE" > "$DEVICE" 2>/dev/null || true

sleep 2

# Step 4: Enable CUPS queue
echo "[$(date +%T)] Activating CUPS queue..."
@cups@/bin/cupsenable HP_LaserJet_1020 2>/dev/null || true
@cups@/bin/cupsaccept HP_LaserJet_1020 2>/dev/null || true

echo "[$(date +%T)] Success! Printer is ready."
```
#### 4. System Configuration
```nix
{ pkgs, ... }:
{
  services.printing = {
    enable = true;
    drivers = [ (pkgs.callPackage ./pkgs/foo2zjs-hp1020 {}) ];
  };
}
```
Then add the printer imperatively (do **not** use `hardware.printers.ensurePrinters` for this printer, as it will fail if the printer is offline during `nixos-rebuild switch` — see issue #78535):
```bash
sudo lpadmin -p HP_LaserJet_1020 -E -v usb://HP/LaserJet_1020 -m foo2zjs:0/HP-LaserJet_1020.ppd
```
#### 5. Usage

Every time you physically turn on the printer:
```bash
sudo hp1020-laserjet-run
```
You will hear a physical "click" from the printer, indicating the firmware is loaded. Then you can print normally.

### Why This Works

1. **No race conditions** — Explicit manual control instead of udev/systemd automation.
2. **No EOF hang** — `timeout 3 cat ... > /dev/usb/lp0` prevents the script from hanging forever.
3. **Fully reproducible** — All paths are hardcoded to `/nix/store` at build time.
4. **Survives upgrades** — Doesn't rely on mutable state in `/var/lib`.
5. **Tested on NixOS 26.05** with kernel 6.18+.

### Additional Notes

- The `foo2zjs` source code can be obtained from the archived GitHub mirror: https://github.com/koenkooi/foo2zjs
- The `sihp1020.img` firmware binary is included in that repository and gets converted to the correct `.dl` format during the Nix build phase via the `arm2hpdl` tool.
