From: "ShamrockLee" <ShamrockLee@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: webex: input method integration fails
Date: Wed, 15 May 2024 21:25:08 +0000
Message-ID: <312044@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/312044
X-GitHub-Login: ShamrockLee
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Describe the bug

The fcitx5 input method framework doesn't work inside the Webex window (search bar, etc.). People who use input methods for another keyboard layout (e.g. Dvorak) or another language (e.g. fcitx-chewing for zh-TW) could only type ASCII characters in QWERTY layout because of this bug.

I haven't tested with other input method frameworks (e.g. IBus). Nevertheless, such kind of integration issues often affect most IM frameworks.

Adding `wrapGAppsHook3` into `nativeBuildInputs` doesn't fix this issue, unlike most other applications which have `gtk3` in their `buildInputs`.

### Steps To Reproduce
Steps to reproduce the behavior:
1. Place `flake.nix`, `flake.lock`, and `configuration.nix` inside "Additional context" under the same directory.
2. `cd` to the above-mentioned directory.
3. `nixos-rebuild --flake path:.#nixos-im-integration build-vm`
4. `./result/bin/run-nixos-vm`
5. Inside the VM, right-click the keyboard icon in the bar down-right the screen, and click "Configure" in the manual.
6. Inside the "Fcitx Configuration" tool window, search for "Dvorak" in the search bar tagged "Search Input Method".
7. Select "Keyboard - English (US) - Dvorak", and click the "<" ("Add") icon.
8. Click the "Ok" button down-right the window.
9. Right-click the desktop, and select "Open in Terminal" inside the manual.
10. Inside the terminal, type some arbitrary letters to see if the keyboard layout is QWERTY. Delete the letters typed without pressing Enter.
11. Press "Ctrl-Space", and see the input method icon inside the system tray in the bar changed from "en" to "us", and the tooltip shows "us (dvorak)". Pressing "Ctrl-Space" multiple time, and it will switch between "en" and "us (Dvorak)".
12. When switching to the "us (Dvorak)" layout, the "asdf" keys in the QWERTY layout will be mapped to "aoeu".
13. Type the command `webex` inside the terminal emulator, switch to the "us (Dvorak)" layout, and press enter.
14. Inside the Webex window, click "Accept" (the EULA) and "Sign-in".
15. Inside the "Enter address" area, try to type some letters, and see that the layout is QWERTY.
16. Pressing "Ctrl-Space", and see that we cannot switch to "us (Dvorak)".
17. See that input methods don't work inside Webex.
18. In the terminal emulator, type the command `poweroff` and press Enter.

### Expected behavior
Input methods work when typing things inside the Webex window.

### Screenshots
![User cannot switch to the Dvorak layout when typing the email address to sign in Webex in the VM.](https://github.com/NixOS/nixpkgs/assets/44064051/b40a617f-b6ec-44e8-ba42-6011ecc9e03f)
![User can switch to the Dvorak layout inside the terminal emulator in the same VM](https://github.com/NixOS/nixpkgs/assets/44064051/4f44e6ac-74e2-4e35-8806-a8b12947863b)

### Additional context
`configuration.nix`
```nix
{ config, pkgs, ... }:

{
  boot.loader.systemd-boot.enable = true;
  boot.loader.efi.canTouchEfiVariables = true;

  environment.systemPackages = with pkgs; [ ];

  nixpkgs.config.allowUnfreePredicate = pkg: true;

  services.xserver.enable = true;

  # Configure keymap in X11
  services.xserver.layout = "us";

  i18n.inputMethod.enabled = "fcitx5";

  services.xserver.displayManager.lightdm.enable = true;
  services.xserver.displayManager.autoLogin.enable = true;
  services.xserver.displayManager.autoLogin.user = "alice";

  services.xserver.desktopManager.lxqt.enable = true;

  users.users.alice = {
    isNormalUser = true;
    extraGroups = [ "wheel" ]; # Enable ‘sudo’ for the user.

    packages = with pkgs; [ webex ];

    initialPassword = "test";
  };

  system.stateVersion = "23.11";
}
```
`flake.nix`
```nix
{
  inputs.nixpkgs.url = "github:NixOS/nixpkgs/nixos-23.11";

  outputs =
    { self, nixpkgs, ... }@inputs:
    let
      inherit (nixpkgs) lib;
      system = "x86_64-linux";
      hostName = "nixos-im-integration";
    in
    {
      nixosConfigurations.${hostName} = lib.nixosSystem {
        inherit lib system;
        modules = [
          ./configuration.nix
        ];
      };
    };
}
```
`flake.lock`
```json
{
  "nodes": {
    "nixpkgs": {
      "locked": {
        "lastModified": 1713725259,
        "narHash": "sha256-9ZR/Rbx5/Z/JZf5ehVNMoz/s5xjpP0a22tL6qNvLt5E=",
        "owner": "NixOS",
        "repo": "nixpkgs",
        "rev": "a5e4bbcb4780c63c79c87d29ea409abf097de3f7",
        "type": "github"
      },
      "original": {
        "owner": "NixOS",
        "ref": "nixos-23.11",
        "repo": "nixpkgs",
        "type": "github"
      }
    },
    "root": {
      "inputs": {
        "nixpkgs": "nixpkgs"
      }
    }
  },
  "root": "root",
  "version": 7
}
```
### Notify maintainers
@uvNikita

### Metadata
Desktop environment: LXQt
Input method: Fcitx5

Please run `nix-shell -p nix-info --run "nix-info -m"` and paste the result.
```console
[user@system:~]$ nix-shell -p nix-info --run "nix-info -m"
 - system: `"x86_64-linux"`
 - host os: `Linux 6.1.84, NixOS, 23.11 (Tapir), 23.11.20240410.b2cf36f`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.18.1`
 - nixpkgs: `/nix/store/66iqv889530b6dnymabx41g9bhq0sijv-source`
```
---

Add a :+1: [reaction] to [issues you find important].

[reaction]: https://github.blog/2016-03-10-add-reactions-to-pull-requests-issues-and-comments/
[issues you find important]: https://github.com/NixOS/nixpkgs/issues?q=is%3Aissue+is%3Aopen+sort%3Areactions-%2B1-desc

---
GitHub: https://github.com/NixOS/nixpkgs/issues/312044
