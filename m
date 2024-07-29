From: "jim3692" <jim3692@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Firefox crashes while screensharing with audio on mesa drivers after NixOS 23.11
Date: Mon, 29 Jul 2024 08:13:12 +0000
Message-ID: <330818@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/330818
X-GitHub-Login: jim3692
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Describe the bug
When trying to screenshare with audio, the tab capturing the screen crashes.

It crashes on both X11 and Wayland sessions.

### Steps To Reproduce
Steps to reproduce the behavior:
1. Install [pipewire-screenadio](https://github.com/IceDBorn/pipewire-screenaudio)
2. Install the [extension on Firefox](https://addons.mozilla.org/firefox/addon/pipewire-screenaudio)
3. If needed, enable the "Access your data for all websites" permission on the "Pipewire Screenaudio" extension
4. Start a video/song
5. Select that video/song from the extension menu and click "Share"
6. Try to start a screenshare on a new Firefox tab (ex from [here](https://www.webrtc-experiment.com/screen-sharing/)), allowing access to "pipewire-screenaudio" when prompted. Do not use "pipewire-screenaudio" as your mic. Firefox will automatically request access to that specific device before prompting for screen selection.
7. The tab with the screenshare will crash

### Expected behavior
The screenshare should start normally, as it did up to NixOS 23.11

### Additional context
The problem seems to affect AMD, Intel, and Nvidia GPUs with the NVK driver

It doesn't affect VirtualBox and Nvidia GPUs with the nvidia driver

More info in our tracked issue [here](https://github.com/IceDBorn/pipewire-screenaudio/issues/102)

Overriding the mesa driver with following snippet doesn't seem to work. We tried nixos-unstable with the mesa driver from 23.11 and the mesa driver 24.0.8 from the commit ef12b15a5b6308b84d2fdcdc50e922fafac7e832
```nix
{ config, pkgs, mesa-drivers, ... }:

{
  nixpkgs.config = {
    packageOverrides = pkgs: {
      mesa-drivers = import mesa-drivers {
        config = config.nixpkgs.config;
        system = "x86_64-linux";
      };
    };
  };

  hardware = {
    opengl = with pkgs.mesa-drivers; {
      enable = true;
      driSupport32Bit = true;
      package = mesa.drivers;
      package32 = pkgsi686Linux.mesa.drivers;
    };
  };
}
```

We also tested different kernels, with no luck:
- 6.1 (as in the Metadata)
- 6.6 (the default in NixOS 24.05)
- 6.9 Zen

The only way we found to make it work is to revert the entire system back to NixOS 23.11 (`nixpkgs.url = "github:NixOS/nixpkgs/nixos-23.11";`

### Metadata
Please run `nix-shell -p nix-info --run "nix-info -m"` and paste the result.

```console
[user@system:~]$ nix-shell -p nix-info --run "nix-info -m"
 - system: `"x86_64-linux"`
 - host os: `Linux 6.1.101, NixOS, 24.11 (Vicuna), 24.11.20240727.b73c222`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.18.5`
 - nixpkgs: `/nix/store/qxf6anli54ij0q1sdlnlgx9hyl658a4v-source`
```

---

Add a :+1: [reaction] to [issues you find important].

[reaction]: https://github.blog/2016-03-10-add-reactions-to-pull-requests-issues-and-comments/
[issues you find important]: https://github.com/NixOS/nixpkgs/issues?q=is%3Aissue+is%3Aopen+sort%3Areactions-%2B1-desc

---
GitHub: https://github.com/NixOS/nixpkgs/issues/330818
