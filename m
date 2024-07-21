From: "NickCao" <NickCao@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Tacking issue for removal of LIBGL_DRIVERS_PATH in mesa
Date: Sun, 21 Jul 2024 14:25:00 +0000
Message-ID: <328923@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/328923
X-GitHub-Login: NickCao
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Describe the bug
In (yet to be released) Mesa 24.2, LIBGL_DRIVERS_PATH is dropped in favor of making all the GL frontends link directly to the Gallium backend driver.

See [Mesa 24.2 Enjoyed Some Last Minute Code Cleaning & Modernization](https://www.phoronix.com/news/Mesa-24.2-Modern-Interfaces)
And [glx/egl/gbm: link directly to gallium ](https://gitlab.freedesktop.org/mesa/mesa/-/merge_requests/29771)

We have a few in tree references to LIBGL_DRIVERS_PATH that should be removed/replaced:

* [x] `plex-desktop`:
  https://github.com/NixOS/nixpkgs/blob/1d3f9997f6c33dd53f492a69e72298782e22e333/pkgs/by-name/pl/plex-desktop/package.nix#L146
* [ ] `llvmpipe-hook`:
  https://github.com/NixOS/nixpkgs/blob/1d3f9997f6c33dd53f492a69e72298782e22e333/pkgs/development/libraries/mesa/llvmpipe-hook.sh#L5
* [x] `nixosTests.turbovnc-headless-server`:
  https://github.com/NixOS/nixpkgs/blob/1d3f9997f6c33dd53f492a69e72298782e22e333/nixos/tests/turbovnc-headless-server.nix#L125
  * Fixed in https://github.com/NixOS/nixpkgs/pull/410000

### Notify maintainers

---
GitHub: https://github.com/NixOS/nixpkgs/issues/328923
