From: "nobodyinperson" <nobodyinperson@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Can't call a program `log`
Date: Wed, 06 Nov 2024 17:14:19 +0000
Message-ID: <354057@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/354057
X-GitHub-Login: nobodyinperson
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Describe the bug

An executable called `log` will not be made available in `/run/current-system/sw/bin` when put into `environment.systemPackages`.

### Steps To Reproduce
Steps to reproduce the behavior:

1. Create a file `vm.nix` with content:

    ```nix
    { pkgs, config, ... }: {
      users.users.me = {
        isNormalUser = true;
        initialPassword = "asdf";
      };
      services.getty.autologinUser = "me";
      environment.systemPackages = with pkgs;
        let
          log = writeShellApplication rec {
            name = "log";
            text = "echo I am named '${name}'";
          };
          logg = writeShellApplication rec {
            name = "logg";
            text = "echo I am named '${name}'";
          };
        in [ log logg ];
      system.stateVersion = "nixos-24.05";
    }
    ```
2. run the VM:

    ```nix
    rm -f *.qcow* # remove any vm images to prevent weirdness
    nix-build '<nixpkgs/nixos>' -I nixpkgs=https://github.com/NixOS/nixpkgs/archive/24.05.tar.gz -I nixos-config=vm.nix -A vm && result/bin/run-nixos-vm`

3. inside the VM, try to execute the `log` command
4. output is `log: command not found`, but executing `logg` correctly prints `I am named logg`.

### Expected behavior

- `log` prints `I am named log`

### Screenshots

![grafik](https://github.com/user-attachments/assets/46bc7cd6-b8c5-436c-bf67-189b12df2df4)

### Additional context

Initial forum post [here](/run/current-system/sw/bin/).

### Notify maintainers

@edolstra introduced the commit that causes this issue 18 years ago: https://github.com/NixOS/nixpkgs/commit/153d4e65a1c4ed37877c4db982727d89df15ea82#diff-1967dcc359700a88592924a2e08cc397d4c8ccedec0717a5f96bafc33ece5e53R62

I wonder what the motivation behind this was. To not put `log` *directories* containing logfiles into the environment? To prevent *files* named `log` from ending up in the environment? What programs produce output files called `log`?

### Metadata

<!-- Please insert the output of running `nix-shell -p nix-info --run "nix-info -m"` below this line -->

 - system: `"x86_64-linux"`
 - host os: `Linux 6.6.57, NixOS, 24.05 (Uakari), 24.05.git.800589017cba`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Lix, like Nix) 2.91.0
System type: x86_64-linux
Additional system types: aarch64-linux, armv7l-linux, i686-linux
Features: gc, signed-caches
System configuration file: /etc/nix/nix.conf
User configuration files: /home/yann/.config/nix/nix.conf:/etc/xdg/nix/nix.conf:/home/yann/.local/share/flatpak/exports/etc/xdg/nix/nix.conf:/var/lib/flatpak/exports/etc/xdg/nix/nix.conf:/home/yann/.nix-profile/etc/xdg/nix/nix.conf:/nix/profile/etc/xdg/nix/nix.conf:/home/yann/.local/state/nix/profile/etc/xdg/nix/nix.conf:/etc/profiles/per-user/yann/etc/xdg/nix/nix.conf:/nix/var/nix/profiles/default/etc/xdg/nix/nix.conf:/run/current-system/sw/etc/xdg/nix/nix.conf
Store directory: /nix/store
State directory: /nix/var/nix
Data directory: /nix/store/lyh0wy4mxmblg3s2isf180qx3wx64mz1-lix-2.91.0/share`
 - channels(root): `"nixos-24.05"`
 - nixpkgs: `/nix/var/nix/profiles/per-user/root/channels/nixos`



---

Add a :+1: [reaction] to [issues you find important].

[reaction]: https://github.blog/2016-03-10-add-reactions-to-pull-requests-issues-and-comments/
[issues you find important]: https://github.com/NixOS/nixpkgs/issues?q=is%3Aissue+is%3Aopen+sort%3Areactions-%2B1-desc

---
GitHub: https://github.com/NixOS/nixpkgs/issues/354057
