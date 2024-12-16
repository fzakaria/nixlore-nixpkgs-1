From: "paparodeo" <paparodeo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] libftdi1: fix build with swig 4.3.0
Date: Mon, 16 Dec 2024 04:26:43 +0000
Message-ID: <364816.c2544568786@nixpkgs.nixlore.dev>
In-Reply-To: <364816@nixpkgs.nixlore.dev>
References: <364816@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/364816#issuecomment-2544568786
X-GitHub-Login: paparodeo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> so it seems to me like the failures are due to `lirc` which for some reason builds on hydra correctly but when trying `nix-build -A lirc --check` on master fails.

looking at `lirc` more it seems that the failure is due to autoconf looking in `/proc/versions` for `Ubuntu` and overriding a configuration value which then will cause the build to fail. was able to fix the build on ubuntu with https://github.com/NixOS/nixpkgs/pull/365491

with that patch for `lirc` everything builds fine.

## `nixpkgs-review` result

Generated using [`nixpkgs-review`](https://github.com/Mic92/nixpkgs-review).

Command: `nixpkgs-review`

---
### `x86_64-linux`

  :white_check_mark: 115 packages built:

- arachne-pnr
- audacious
- audacious-plugins
- avrdude
- avrdudess
- blackmagic
- brainflow
- collectd
- dvdstyler
- fbida
- fgallery
- flashprog
- flashrom
- fujprog
- fw-ectool
- geeqie
- gjay
- glasgow
- glasgow.dist
- icestorm
- indi-3rdparty.indi-mgen
- indi-3rdparty.indi-nightscape
- indi-3rdparty.indi-qsi
- indi-full-nonfree
- jtag-remote-server
- klipper-firmware
- klipper-flash
- kodi (kodiPackages.kodi)
- kodi-gbm
- kodi-wayland
- kodiPackages.a4ksubtitles
- kodiPackages.archive_tool
- kodiPackages.iagl
- kodiPackages.inputstream-adaptive
- kodiPackages.inputstream-ffmpegdirect
- kodiPackages.inputstream-rtmp
- kodiPackages.invidious
- kodiPackages.joystick
- kodiPackages.kodi-platform
- kodiPackages.libretro
- kodiPackages.libretro-2048
- kodiPackages.libretro-fuse
- kodiPackages.libretro-genplus
- kodiPackages.libretro-mgba
- kodiPackages.libretro-nestopia
- kodiPackages.libretro-snes9x
- kodiPackages.netflix
- kodiPackages.orftvthek
- kodiPackages.pvr-hdhomerun
- kodiPackages.pvr-hts
- kodiPackages.pvr-iptvsimple
- kodiPackages.pvr-vdr-vnsi
- kodiPackages.steam-controller
- kodiPackages.vfs-libarchive
- kodiPackages.vfs-rar
- kodiPackages.vfs-sftp
- kodiPackages.visualization-fishbmc
- kodiPackages.visualization-goom
- kodiPackages.visualization-matrix
- kodiPackages.visualization-pictureit
- kodiPackages.visualization-projectm
- kodiPackages.visualization-shadertoy
- kodiPackages.visualization-spectrum
- kodiPackages.visualization-starburst
- kodiPackages.visualization-waveform
- kodiPackages.youtube
- libexsid
- libexsid.doc
- libftdi1
- libsidplayfp
- libsidplayfp.doc
- libsigrok
- lirc (python312Packages.lirc)
- nextpnr
- nextpnrWithGui
- ola
- openfpgaloader
- openocd
- openocd-rp2040
- opentx
- paprefs
- pulseaudioFull
- pulseaudioFull.dev
- pulseview
- python311Packages.brainflow
- python311Packages.brainflow.dist
- python311Packages.lirc
- python311Packages.pylibftdi
- python311Packages.pylibftdi.dist
- python311Packages.sigrok
- python312Packages.brainflow
- python312Packages.brainflow.dist
- python312Packages.pylibftdi
- python312Packages.pylibftdi.dist
- python312Packages.sigrok
- qlcplus
- qmk
- qmk.dist
- qmmp
- qmplay2 (qmplay2-qt6)
- qmplay2-qt5
- raspberrypi-eeprom
- ravedude
- rhythmbox
- rosegarden
- sd-mux-ctrl
- sidplayfp
- sigrok-cli
- smuview
- tinygo
- urjtag
- xine-ui
- xine-ui.dev
- xine-ui.lib
- xine-ui.man
