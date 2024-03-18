From: "Kernald" <Kernald@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] python3Packages.mediafile: 0.10.1 -> 0.12.0
Date: Mon, 18 Mar 2024 22:29:56 +0000
Message-ID: <291184.c2005159480@nixpkgs.nixlore.dev>
In-Reply-To: <291184@nixpkgs.nixlore.dev>
References: <291184@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/291184#issuecomment-2005159480
X-GitHub-Login: Kernald
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Building `beets-extrafiles` (https://github.com/NixOS/nixpkgs/blob/nixos-unstable/pkgs/tools/audio/beets/plugins/extrafiles.nix) as a plugin to beets is now broken as far as I understand:

```
error: builder for '/nix/store/9bpavjz02ja94i4lmqwlldwm7dpq8gqg-beets-1.6.0.drv' failed with exit code 1;
       last 10 log lines:
       >     dependency chain:
       >       this derivation: /nix/store/klijbhfx19v9r50p9lxgr7dz7sjlzxp6-beets-1.6.0
       >       ...depending on: /nix/store/kbj7yargkxgpqx7m4wg8sx2mpkjkz6rs-python3.11-mediafile-0.10.1
       >   mediafile 0.12.0 (/nix/store/ss4zs44dc48clwnfq0s0lrp7d2fr02zf-python3.11-mediafile-0.12.0)
       >     dependency chain:
       >       this derivation: /nix/store/klijbhfx19v9r50p9lxgr7dz7sjlzxp6-beets-1.6.0
       >       ...depending on: /nix/store/8p94qw89gxs6hlhin6nwwb33hh0x3mjz-beets-extrafiles-unstable-2020-12-13
       >       ...depending on: /nix/store/ss4zs44dc48clwnfq0s0lrp7d2fr02zf-python3.11-mediafile-0.12.0
       >
       > Package duplicates found in closure, see above. Usually this happens if two packages depend on different version of the same dependency.
       For full logs, run 'nix log /nix/store/9bpavjz02ja94i4lmqwlldwm7dpq8gqg-beets-1.6.0.drv'.
error: 1 dependencies of derivation '/nix/store/66fnglghryamfww6zhhjibc0a1ld8pqq-beets-1.6.0-fish-completions.drv' failed to build
error: 1 dependencies of derivation '/nix/store/378ga8kwj98k1b1mz5hf5sq53zrzf8ha-home-manager-path.drv' failed to build
error: 1 dependencies of derivation '/nix/store/ih93vk1hhjq2b4wfypjr2if9qh8nxw02-man-paths.drv' failed to build
error: 1 dependencies of derivation '/nix/store/fzw4h5gl6qs4l627vggffhd9fn1270ri-home-manager-generation.drv' failed to build
error: 1 dependencies of derivation '/nix/store/aiqvh48yphw83iwsqcv9jj4q4z0giphl-user-environment.drv' failed to build
error: 1 dependencies of derivation '/nix/store/w5sppqg481ypzfb5v2n4kr4ygzb4g43i-etc.drv' failed to build
error: 1 dependencies of derivation '/nix/store/417wv7d58si0mbcihh385cj1f3fb9y3h-nixos-system-galatea-24.05.20240318.e367f7a.drv' failed to build
```

This is while building beets this way:
```
  programs.beets = {
    enable = true;
    package = pkgs.beets.override {
      pluginOverrides = {
        alternatives = {
          enable = true;
          propagatedBuildInputs = [ pkgs.beetsPackages.alternatives ];
        };
        copyartifacts = {
          enable = true;
          propagatedBuildInputs = [ pkgs.beetsPackages.copyartifacts ];
        };
        extrafiles = {
          enable = true;
          propagatedBuildInputs = [ pkgs.beetsPackages.extrafiles ];
        };
      };
    };
    # ...
  };
```
