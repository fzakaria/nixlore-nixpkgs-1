From: "lpchaim" <lpchaim@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/1] terraform-providers.proxmox: init at 2.9.14
Date: Sat, 21 Oct 2023 00:27:13 +0000
Message-ID: <262420@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/262420
X-GitHub-Login: lpchaim
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## Description of changes

This PR adds the [Proxmox provider](https://registry.terraform.io/providers/Telmate/proxmox/latest/docs) to the available Terraform plugins using the existing `pkgs/applications/networking/cluster/terraform-providers/update-provider` script. I ran it as follows:
```sh
update-provider Telmate/proxmox
```
After that, I verified the file in the same path `providers.json` got updated as expected. With said changes in place, the following `shell.nix` was enough to then provide a nix-shell with the expected functionality:
```nix
with import ../nixpkgs {}; # Points to my local fork with the changes from this commit
pkgs.mkShell {
  buildInputs = with pkgs; [
    (terraform.withPlugins (b: with b; [
      proxmox
    ]))
  ];
}
```
## Things done

- Built on platform(s)
  - [x] x86_64-linux
    - Only one I have access to at the moment, unfortunately
  - [ ] aarch64-linux
    - This did work when I tried cross compiling with the instructions from [here](https://nixos.wiki/wiki/Cross_Compiling#How_to_obtain_a_shell_with_a_cross_compiler), not sure if that counts. I couldn't test the remaining two since they don't seem to be supported as targets according to the error messages, at least in my setup.
  - [ ] x86_64-darwin
  - [ ] aarch64-darwin
- [x] Tested, as applicable:
  - [package tests](https://nixos.org/manual/nixpkgs/unstable/#sec-package-tests)
  - or, for functions and "core" functionality, tests in [lib/tests](https://github.com/NixOS/nixpkgs/blob/master/lib/tests) or [pkgs/test](https://github.com/NixOS/nixpkgs/blob/master/pkgs/test)
  - made sure NixOS tests are [linked](https://nixos.org/manual/nixpkgs/unstable/#ssec-nixos-tests-linking) to the relevant packages
- [x] Tested compilation of all packages that depend on this change using `nix-shell -p nixpkgs-review --run "nixpkgs-review rev HEAD"`. Note: all changes have to be committed, also see [nixpkgs-review usage](https://github.com/Mic92/nixpkgs-review#usage)
- [x] Tested basic functionality of all binary files (usually in `./result/bin/`)
- [23.11 Release Notes](https://github.com/NixOS/nixpkgs/blob/master/nixos/doc/manual/release-notes/rl-2311.section.md) (or backporting [23.05 Release notes](https://github.com/NixOS/nixpkgs/blob/master/nixos/doc/manual/release-notes/rl-2305.section.md))
  - [ ] (Package updates) Added a release notes entry if the change is major or breaking
  - [x] (Module updates) Added a release notes entry if the change is significant
  - [ ] (Module addition) Added a release notes entry if adding a new NixOS module
- [x] Fits [CONTRIBUTING.md](https://github.com/NixOS/nixpkgs/blob/master/CONTRIBUTING.md).

---
GitHub: https://github.com/NixOS/nixpkgs/pull/262420
base-commit: 6b4e45787b7362fd20f1049e4a0ea42508a05715
