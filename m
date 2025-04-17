From: "three" <three@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/2] hoarder: rename to karakeep, nixos/karakeep: init module
Date: Thu, 17 Apr 2025 21:42:51 +0000
Message-ID: <399603@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/399603
X-GitHub-Login: three
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The work in this PR is split up into two commits.

**First, we upgrade Hoarder (now Karakeep)** from `v0.23.0` to `v0.23.2`. Here is [the changelog](https://github.com/karakeep-app/karakeep/releases/tag/v0.23.1) for this release[^1]. During this upgrade Hoarder has been renamed to Karakeep, so this commit also changes all references from Hoarder to Karakeep. I have not made an effort to keep the changes backwards compatible. At the very least, if someone was using the `hoarder-cli` command that is now `karakeep`.

[^1]: `v0.23.1` is the real release and is the exact same code as `v0.23.2`

**Second a NixOS module has been initialized** for Karakeep. The module by default will create Karakeep web, workers and browser services which together provides all the basic functionality of Karakeep. The vast majority of things a user might want to configure are configurable, however this first version of the module does not enumerate every option.

I am not affiliated with the Karakeep project.

## Things done

- Built on platform(s)
  - [x] x86_64-linux
  - [ ] aarch64-linux
  - [ ] x86_64-darwin
  - [ ] aarch64-darwin
- For non-Linux: Is sandboxing enabled in `nix.conf`? (See [Nix manual](https://nixos.org/manual/nix/stable/command-ref/conf-file.html))
  - [ ] `sandbox = relaxed`
  - [ ] `sandbox = true`
- [ ] Tested, as applicable:
  - [NixOS test(s)](https://nixos.org/manual/nixos/unstable/index.html#sec-nixos-tests) (look inside [nixos/tests](https://github.com/NixOS/nixpkgs/blob/master/nixos/tests))
  - and/or [package tests](https://github.com/NixOS/nixpkgs/blob/master/pkgs/README.md#package-tests)
  - or, for functions and "core" functionality, tests in [lib/tests](https://github.com/NixOS/nixpkgs/blob/master/lib/tests) or [pkgs/test](https://github.com/NixOS/nixpkgs/blob/master/pkgs/test)
  - made sure NixOS tests are [linked](https://github.com/NixOS/nixpkgs/blob/master/pkgs/README.md#linking-nixos-module-tests-to-a-package) to the relevant packages
- [ ] Tested compilation of all packages that depend on this change using `nix-shell -p nixpkgs-review --run "nixpkgs-review rev HEAD"`. Note: all changes have to be committed, also see [nixpkgs-review usage](https://github.com/Mic92/nixpkgs-review#usage)
- [ ] Tested basic functionality of all binary files (usually in `./result/bin/`)
- [25.05 Release Notes](https://github.com/NixOS/nixpkgs/blob/master/nixos/doc/manual/release-notes/rl-2505.section.md) (or backporting [24.11](https://github.com/NixOS/nixpkgs/blob/master/nixos/doc/manual/release-notes/rl-2411.section.md) and [25.05](https://github.com/NixOS/nixpkgs/blob/master/nixos/doc/manual/release-notes/rl-2505.section.md) Release notes)
  - [ ] (Package updates) Added a release notes entry if the change is major or breaking
  - [ ] (Module updates) Added a release notes entry if the change is significant
  - [ ] (Module addition) Added a release notes entry if adding a new NixOS module
- [x] Fits [CONTRIBUTING.md](https://github.com/NixOS/nixpkgs/blob/master/CONTRIBUTING.md).

## Known Limitations

These should be fixed but I think for a v1 can wait for another time,

- In my [original Hoarder pr](https://github.com/NixOS/nixpkgs/pull/374312) I mentioned an issue where caching errors appear in the logs (I included the logs in the PR description). This is still an issue, but doesn't seem to effect functionality.
- I include `yt-dlp` and `monolith` in the worker service's path. Either of these packages may not be necessary depending on how Karakeep has been configured.
- For ease of use the data paths, NextJS secret and Meillisearch secret are setup automatically. However there is no easy way to override this behavior.
- Karakeep and NextJS (the framework Karakeep uses) together have *many* knobs that can be set via environment variables. I have not enumerated these options and users will have to read the relevant documentation.

## Testing

Example Configuration and Video
I have been testing this on my homelab, with a configuration that looks roughly like this,
```nix
    services.karakeep = {
      enable = true;
      browser.port = 9223;
      extraEnvironment = {
        PORT = "3002";
        NEXTAUTH_URL = "https://karakeep.eample.com";
        DISABLE_NEW_RELEASE_CHECK = "true";
        CRAWLER_HEADLESS_BROWSER = "true";
        CRAWLER_STORE_SCREENSHOT = "true";
        CRAWLER_FULL_PAGE_SCREENSHOT = "true";
        CRAWLER_FULL_PAGE_ARCHIVE = "true";
        CRAWLER_VIDEO_DOWNLOAD = "true";
        CRAWLER_VIDEO_DOWNLOAD_MAX_SIZE = "-1";
      };
      extraShell = ''
        export OPENAI_API_KEY="$(</etc/secrets/openai_api_key)"
      '';
    };
```
Here is a video demonstrating the functionality. Note because the video download is slow I need to refresh the page to see the downloaded video.

https://github.com/user-attachments/assets/581ac45b-a2f4-4fa8-a6a8-44b2549f5205

Virtual Machine Testbench
While on my mac I used the following to quickly start up a virtual machine with the karakeep service running. Admittedly I should learn and use the NixOS tooling for testing stuff in virtual machines. But, regardless, if you run `nix build . && ./result/bin/run-nixos-vim` Karakeep should start running forwarded to port 3000.
```nix
{
  description = "Testbed";

  inputs = {
    nixpkgs.url = "github:nixos/nixpkgs?ref=nixos-unstable";
    nixpkgsTest.url = "github:three/nixpkgs/karakeep";
    flake-utils.url = "github:numtide/flake-utils";
  };

  outputs = { self, nixpkgs, nixpkgsTest, flake-utils }:
    flake-utils.lib.eachDefaultSystem (system:
      let
        pkgs = nixpkgs.legacyPackages.${system};
        pkgsTest = import nixpkgsTest { system = "x86_64-linux"; };

        nixosConfig = pkgsTest.nixos {
          system.stateVersion = "25.05";
          imports = [
            "${nixpkgsTest}/nixos/modules/installer/netboot/netboot.nix"
            "${nixpkgsTest}/nixos/modules/profiles/base.nix"
          ];
          networking = {
            firewall.enable = false;
            nftables.enable = false;
          };
          services.xserver.enable = false;
          services.getty.autologinUser = "nixos";
          security.sudo = {
            enable = true;
            wheelNeedsPassword = false;
          };
          users.users.nixos = {
            isNormalUser = true;
            extraGroups = [ "wheel" ];
          };
          environment.systemPackages = with pkgsTest; [
            bash htop neovim
          ];

          services.karakeep.enable = true;
        };

        netboot = nixosConfig.config.system.build.kexecTree;
        vmScript = pkgs.writeScriptBin "run-nixos-vm" ''
          #!${pkgs.bash}/bin/bash
          ${pkgs.qemu}/bin/qemu-system-x86_64 \
            -cpu max \
            -m 8192 \
            -kernel ${netboot}/bzImage \
            -initrd ${netboot}/initrd.gz \
            -append "init=${nixosConfig.config.system.build.toplevel}/init ${toString nixosConfig.config.boot.kernelParams}" \
            -netdev user,id=net0,hostfwd=tcp::3000-:3000 -device e1000,netdev=net0
          '';

      in {
        packages.default = pkgs.symlinkJoin {
          name = "hoarder-testbed-tools";
          paths = [
            pkgs.qemu
            vmScript
            netboot
          ];
        };
      }
    );
}
```
---

Add a :+1: [reaction] to [pull requests you find important].

[reaction]: https://github.blog/2016-03-10-add-reactions-to-pull-requests-issues-and-comments/
[pull requests you find important]: https://github.com/NixOS/nixpkgs/pulls?q=is%3Aopen+sort%3Areactions-%2B1-desc

---
GitHub: https://github.com/NixOS/nixpkgs/pull/399603
base-commit: c23026638018f4f2f84e66e9e276fb33d4d9e40d
