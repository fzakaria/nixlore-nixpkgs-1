From: "me-and" <me-and@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Plasma6 on Hyper-V is broken by switch to Wayland
Date: Fri, 10 Jan 2025 16:47:23 +0000
Message-ID: <372703@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/372703
X-GitHub-Login: me-and
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## Describe the bug

In #368074 and #368084, NixOS swapped to using Wayland by default for Plasma6 systems, in unstable and 24.11 respectively. On Hyper-V, this prevents the window manager from ever loading; instead all you get is the systemd startup log as far as `[ OK  ] Reached Target Graphical Interface`.

## Steps To Reproduce

Steps to reproduce the behavior:

1. Get a checkout of nixpkgs and install [`nixos-generators`](https://github.com/nix-community/nixos-generators).

2. I've been testing with the following `configuration.nix` (most of which is just personal preference for a minimal image):

    ```nix
    {
      config,
      lib,
      pkgs,
      ...
    }: {
      users.users.root.password = "";
      services.getty.autologinUser = lib.mkDefault "root";

      boot.loader.systemd-boot.enable = true;
      boot.loader.efi.canTouchEfiVariables = true;
      boot.tmp.cleanOnBoot = true;

      virtualisation.diskSize = 1024 * 20;
      virtualisation.hypervGuest.videoMode = "1920x1080";

      nix.settings = {
        trusted-users = ["@wheel"];
        sandbox = "relaxed";
        experimental-features = ["nix-command"];
      };

      services.xserver.enable = true;
      services.displayManager.sddm.enable = true;
      services.desktopManager.plasma6.enable = true;
      services.xserver.excludePackages = [pkgs.xterm];

      time.timeZone = "Europe/London";
      i18n.defaultLocale = "en_GB.UTF-8";
      services.xserver.xkb.layout = "gb";
      services.xserver.xkb.variant = "dvorak";
      console.useXkbConfig = true;

      programs.vim.enable = true;
      programs.vim.defaultEditor = true;

      system.stateVersion = "24.05";
    }
    ```

3. Go to your nixpkgs repository and check out a relevant commit:
    - To demonstrate the breakage: `git switch --detach f3160e4c2f38`
    - To get the parent of that commit to demonstrate it was working before the change: `git switch --detach f3160e4c2f38^`

4. Build a VHDX file to use in Hyper-V:

    ```
    nixos-generate -c configuration.nix -f hyperv -I nixos=$PWD -I nixpkgs=$PWD
    ```

5. Copy the .vhdx file out of the store and onto your Hyper-V host, and set up a Hyper-V VM using the defaults except for (a) using a Generation 2 VM, (b) selecting the generated .vhdx as the hard disk, and (c) disabling Secure Boot.

6. Boot the VM.

## Expected behavior

The system boots to the SDDM greeter.

## Screenshots

![{1B149A47-2045-4B16-92C6-747636ABA2C4}](https://github.com/user-attachments/assets/5be64741-3f85-4ee9-89ca-1c0201f31eb2)

## Additional context

This change was introduced to fix #363797.

Short term, I suspect we should do one or both of:

- Back out this change from 24.11, since it's clearly a regression in some circumstances even if it fixes others
- Change `services.displayManager.sddm.wayland.enable` from `mkDefault true` to `mkDefault (!config.virtualisation.hypervGuest.enable)`

Longer-term we should probably work out why Hyper-V and Plasma+Wayland aren't playing nicely together. I'd _guess_ that's an upstream problem, but I've not tried investigating and wouldn't be sure where to start.

## Metadata

- system: `"x86_64-linux"`
- host os: `Linux 6.6.67, NixOS, 24.11 (Vicuna), 24.11pre-git`
- multi-user?: `no`
- sandbox: `yes`
- version: `nix-env (Nix) 2.24.10`
- nixpkgs: `/nix/var/nix/profiles/per-user/root/channels/nixos`

## Notify maintainers

Not sure who's entirely appropriate here, but making a few hopefully-reasonable guesses:

- Author of the PR: @K900 
- Maintainers for `kdePackages.qtwayland`: @milahu @NickCao 

---

Note for maintainers: Please tag this issue in your PR.

---

Add a :+1: [reaction] to [issues you find important].

[reaction]: https://github.blog/2016-03-10-add-reactions-to-pull-requests-issues-and-comments/
[issues you find important]: https://github.com/NixOS/nixpkgs/issues?q=is%3Aissue+is%3Aopen+sort%3Areactions-%2B1-desc

---
GitHub: https://github.com/NixOS/nixpkgs/issues/372703
