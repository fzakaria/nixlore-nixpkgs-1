From: "maartenbeeckmans" <maartenbeeckmans@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Build failure: ipu6-drivers
Date: Mon, 20 Nov 2023 08:24:12 +0000
Message-ID: <267416.c1818440478@nixpkgs.nixlore.dev>
In-Reply-To: <267416@nixpkgs.nixlore.dev>
References: <267416@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/267416#issuecomment-1818440478
X-GitHub-Login: maartenbeeckmans
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I have the same issue on 23.05. Did you already find a solution? 

```
# nix-shell -p nix-info --run "nix-info -m"
 - system: `"x86_64-linux"`
 - host os: `Linux 6.1.55, NixOS, 23.05 (Stoat), 23.05.20231119.0c5678d`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.13.6`
 - channels(root): `"nixos-23.05"`
 - nixpkgs: `/nix/var/nix/profiles/per-user/root/channels/nixos`
 ```
 
 ```
 # nixos-rebuild test --flake .#laptop
building the system configuration...
error: builder for '/nix/store/ibkxd2kg6cw583i4rh686dzvsnynpzn5-icamerasrc-ipu6-unstable-2023-03-09.drv' failed to produce output path for output 'out' at '/nix/store/ibkxd2kg6cw583i4rh686dzvsnynpzn5-icamerasrc-ipu6-unstable-2023-03-09.drv.chroot/nix/store/5qxcd5kk1yrpq9rkwnircsybsmz6hzfb-icamerasrc-ipu6-unstable-2023-03-09'
error: 1 dependencies of derivation '/nix/store/9d0q53h7c8z0gpd70wy326pk0m36mzb6-unit-v4l2-relayd-ipu6.service.drv' failed to build
error: 1 dependencies of derivation '/nix/store/bh9a8fi2s8ixgb3wv1xq53cpiw5g2d0g-system-units.drv' failed to build
error: 1 dependencies of derivation '/nix/store/3zz7pd4mzdnp0z1g8kbpqy178bvlz4r9-etc.drv' failed to build
error: 1 dependencies of derivation '/nix/store/8wsfa9xavs86i56wbhhqymz74crqrpmm-nixos-system-nixos-23.05.20231119.0c5678d.drv' failed to build
```
