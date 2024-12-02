From: "michaelgrahamevans" <michaelgrahamevans@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: GNOME Settings no longer shows the Remote Desktop settings
Date: Mon, 02 Dec 2024 17:44:11 +0000
Message-ID: <361163@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/361163
X-GitHub-Login: michaelgrahamevans
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## Describe the bug

GNOME Settings does not show the Remote Desktop row and settings in the System page.

## Steps To Reproduce

Steps to reproduce the behavior:

1. Install GNOME
1. Enable the `gnome-remote-desktop` service with `services.gnome.gnome-remote-desktop.enable = true;`
2. Open GNOME Settings
3. Go to the System page

Here's a flake I used for testing
```nix
{
  inputs.nixpkgs.url = "github:nixos/nixpkgs/nixos-24.11";

  outputs = { self, nixpkgs }: {
    nixosConfigurations = {
      test-gnome-remote-desktop = nixpkgs.lib.nixosSystem {
        system = "x86_64-linux";
        modules = [
          {
            services.xserver = {
              enable = true;
              desktopManager.gnome.enable = true;
              displayManager.gdm.enable = true;
            };

            services.gnome.gnome-remote-desktop.enable = true;

            users.users.nixos = {
              initialPassword = "password";
              isNormalUser = true;
              group = "nixos";
            };
            users.groups.nixos = { };
          }
        ];
      };
    };
  };
}
```
`nixos-rebuild build-vm --flake .#test-gnome-remote-desktop`

## Expected behavior

The System page should show a Remote Desktop row and clicking the row should allow me to edit settings and enable remote desktop connections.

## Screenshots

### Remote Desktop row showing in GNOME 46 / NixOS 24.05

![Remote Desktop row showing in GNOME 46 / NixOS 24.05](https://github.com/user-attachments/assets/44462490-5c79-49be-b775-da1b00ab6b96)

### Remote Desktop row _not_ showing in GNOME 47 / NixOS 24.11

![Remote Desktop row _not_ showing in GNOME 47 / NixOS 24.11](https://github.com/user-attachments/assets/e79c12dc-9146-4b8c-a23b-564f9a07f807)

## Additional context

## Metadata

 - system: `"x86_64-linux"`
 - host os: `Linux 6.6.63, NixOS, 24.11 (Vicuna), 24.11.20241130.62c435d`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.24.10`
 - nixpkgs: `/nix/store/ljk3wvwqqzbmz0pys49ii18qmsi5aibc-source`

## Notify maintainers

@NixOS/gnome

---

Note for maintainers: Please tag this issue in your PR.

---

Add a :+1: [reaction] to [issues you find important].

[reaction]: https://github.blog/2016-03-10-add-reactions-to-pull-requests-issues-and-comments/
[issues you find important]: https://github.com/NixOS/nixpkgs/issues?q=is%3Aissue+is%3Aopen+sort%3Areactions-%2B1-desc

---
GitHub: https://github.com/NixOS/nixpkgs/issues/361163
