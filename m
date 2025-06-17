From: "Vaisakhkm2625" <Vaisakhkm2625@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: niri: mesa error
Date: Tue, 17 Jun 2025 22:41:14 +0000
Message-ID: <373273.c2982032343@nixpkgs.nixlore.dev>
In-Reply-To: <373273@nixpkgs.nixlore.dev>
References: <373273@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/373273#issuecomment-2982032343
X-GitHub-Login: Vaisakhkm2625
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

today i got the same error in nixos running from TTY, while from source... (offical stable package is working fine...)
screen just going blankt

and setting `GBM_BACKENDS_PATH` didn't  helped ether...

```
nix build   
GBM_BACKENDS_PATH="$(nix build --no-link --print-out-paths nixpk
gs\#mesa.drivers)/lib/gbm"
./result/bin/niri

```

```
2025-06-17T22:13:04.393551Z  INFO niri: starting version 25.05.1 (v25.05.1-29-gf3f6e79e-modified)
2025-06-17T22:13:04.455274Z DEBUG niri_config: loaded config from "/home/vaisakh/.config/niri/config.kdl"
2025-06-17T22:13:04.526254Z DEBUG niri::backend::tty: attempting to use render node from config: "/dev/dri/card1"
2025-06-17T22:13:04.526742Z  WARN niri::backend::tty: DRM node "/dev/dri/card1" is not a render node
2025-06-17T22:13:04.526829Z  INFO niri::backend::tty: using as the render node: "/dev/dri/renderD128"
2025-06-17T22:13:04.605686Z DEBUG niri::backend::tty: device added: 57857 "/dev/dri/card1"
MESA-LOADER: failed to open dri: /run/opengl-driver/lib/gbm/dri_gbm.so: cannot open shared object file: No such file or directory (search paths /run/opengl-driver/lib/gbm, suffix _gbm)
2025-06-17T22:13:04.896671Z  WARN niri::backend::tty: error adding device: No such file or directory (os error 2)
2025-06-17T22:13:04.896758Z  INFO niri: listening on Wayland socket: wayland-1
2025-06-17T22:13:04.896769Z  INFO niri: IPC listening on: /run/user/1000/niri.wayland-1.2080.sock
2025-06-17T22:13:04.898632Z  INFO niri::utils::xwayland::satellite: error spawning xwayland-satellite at "xwayland-satellite", disabling integration: No such file or directory (os error 2)
2025-06-17T22:13:17.625228Z DEBUG niri::backend::tty: pausing session
2025-06-17T22:17:25.163354Z DEBUG niri::backend::tty: resuming session
2025-06-17T22:17:25.236160Z DEBUG niri::backend::tty: device added: 57857 "/dev/dri/card1"
2025-06-17T22:17:25.236747Z  WARN niri::backend::tty: error adding device: Failed to open device: Resource temporarily unavailable (os error 11)
libinput error: event10 - MSFT0001:01 04F3:31BE Touchpad: kernel bug: Touch jump detected and discarded.
See https://wayland.freedesktop.org/libinput/doc/1.27.1/touchpad-jumping-cursors.html for details
2025-06-17T22:17:38.256211Z DEBUG niri::backend::tty: pausing session
2025-06-17T22:18:16.421012Z DEBUG niri::backend::tty: resuming session
2025-06-17T22:18:16.493006Z DEBUG niri::backend::tty: device added: 57857 "/dev/dri/card1"
MESA-LOADER: failed to open dri: /run/opengl-driver/lib/gbm/dri_gbm.so: cannot open shared object file: No such file or directory (search paths /run/opengl-driver/lib/gbm, suffix _gbm)
2025-06-17T22:18:16.514597Z  WARN niri::backend::tty: error adding device: No such file or directory (os error 2)
2025-06-17T22:18:22.637253Z DEBUG niri::backend::tty: pausing session
```
