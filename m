From: "lilioid" <lilioid@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: nixos-rebuild-ng: fails for flake building a system definition with "." in its name
Date: Fri, 30 May 2025 12:45:16 +0000
Message-ID: <412328@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/412328
X-GitHub-Login: lilioid
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Nixpkgs version

Stable (25.05)

### Describe the bug

When trying to build a system closure from a flake and the system definition contains a "." in its name, the build fails.

This is due to *nixos-rebuild-ng* trying to evaluate the flake definition without properly quoting the system name. While *nixos-rebuild* internally evaluates the attribute `nixosConfigurations."mysystem.example.com".config.system.build.toplevel` (wich works), *nixos-rebuild-ng* omits the quotation marks and incorrectly tries to use `nixosConfigurations.mysystem.example.com.config.system.build.toplevel`.

### Steps to reproduce

1. Create a flake that defines a `nixosConfigurations` output where each output system is identified using a FQDN. For example:

    ```nix
    # flake.nix
    {
      description = "A very basic flake";
      inputs = {
        nixpkgs.url = "github:nixos/nixpkgs?ref=nixos-unstable";
      };
      outputs = { nixpkgs, ... }: {
        nixosConfigurations."mysystem.example.com" = nixpkgs.lib.nixosSystem {
    #                       ^^^^^^^^^^^^^^^^^^^^^^ 
    #
          modules = [{
            nixpkgs.hostPlatform = "x86_64-linux";
            fileSystems."/" = {
              device = "/dev/sda";
            };
            boot.loader.grub.devices = [ "/dev/sda" ];
          }];
        };
      };
    }
    ```

2. Build the system with *nixos-rebuild-ng* and observe that it fails:

    ```bash
    nixos-rebuild-ng build --flake ".#mysystem.example.com"
    ```

3. For comparison, building the same configuration with *nixos-rebuild* works flawlessly.

    ```bash
    nixos-rebuild build --flake ".#mysystem.example.com"
    ```

### Expected behaviour

The build should succeed

### Screenshots

_No response_

### Relevant log output

```console
building the system configuration...
error: flake 'path:/home/me/tmp' does not provide attribute 'packages.x86_64-linux.nixosConfigurations.mysystem.example.com.config.system.build.toplevel', 'legacyPackages.x86_64-linux.nixosConfigurations.mysystem.example.com.config.system.build.toplevel' or 'nixosConfigurations.mysystem.example.com.config.system.build.toplevel'
Command '['nix', '--extra-experimental-features', 'nix-command flakes', 'build', '--print-out-paths', '.#nixosConfigurations.mysystem.example.com.config.system.build.toplevel']' returned non-zero exit status 1.
```

### Additional context

_No response_

### System metadata

 - system: `"x86_64-linux"`
 - host os: `Linux 6.12.30, NixOS, 25.05 (Warbler), 25.05.20250522.55d1f92`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Lix, like Nix) 2.93.0
System type: x86_64-linux
Additional system types: aarch64-linux, i686-linux
Features: gc, signed-caches
System configuration file: /etc/nix/nix.conf
User configuration files: /home/lilly/.config/nix/nix.conf:/etc/xdg/nix/nix.conf:/home/lilly/.nix-profile/etc/xdg/nix/nix.conf:/nix/profile/etc/xdg/nix/nix.conf:/home/lilly/.local/state/nix/profile/etc/xdg/nix/nix.conf:/etc/profiles/per-user/lilly/etc/xdg/nix/nix.conf:/nix/var/nix/profiles/default/etc/xdg/nix/nix.conf:/run/current-system/sw/etc/xdg/nix/nix.conf:/nix/store/7rwmaip49agcl4dslip71n9lbn401z0m-gnome-settings-daemon-48.1/etc/xdg/nix/nix.conf
Store directory: /nix/store
State directory: /nix/var/nix
Data directory: /nix/store/7wv7x01fjp05n40yb263wlrm0hvhzbyn-lix-2.93.0/share`
 - nixpkgs: `/nix/store/2g8wdl6qgkpk9dhj9rir7zkf9nxnjqzw-source`

### Notify maintainers

@thiagokokada 

---

**Note for maintainers:** Please tag this issue in your pull request description. (i.e. `Resolves #ISSUE`.)


### I assert that this issue is relevant for Nixpkgs

- [x] I assert that this is a bug and not a support request.
- [x] I assert that this is not a [duplicate of an existing issue](https://github.com/NixOS/nixpkgs/issues?q=is%3Aopen+is%3Aissue+label%3A%220.kind%3A+bug%22+-label%3A%226.topic%3A+darwin%22+-label%3A%226.topic%3A+nixos%22). 
- [x] I assert that I have read the [NixOS Code of Conduct](https://github.com/NixOS/.github/blob/master/CODE_OF_CONDUCT.md) and agree to abide by it.

### Is this issue important to you?

Add a :+1: [reaction] to [issues you find important].

[reaction]: https://github.blog/2016-03-10-add-reactions-to-pull-requests-issues-and-comments/
[issues you find important]: https://github.com/NixOS/nixpkgs/issues?q=is%3Aissue+is%3Aopen+sort%3Areactions-%2B1-desc

---
GitHub: https://github.com/NixOS/nixpkgs/issues/412328
