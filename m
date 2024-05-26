From: "nomen-fictus" <nomen-fictus@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Cross compilation failure: OpenJDK
Date: Sun, 26 May 2024 19:46:14 +0000
Message-ID: <314927@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/314927
X-GitHub-Login: nomen-fictus
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Steps To Reproduce

Steps to reproduce the behavior:
1. build ```pkgs.pkgsCross.aarch64-multiplatform.openjdk17_headless``` on an x64 machine.
### Build log
[openjdk17_headless build log](https://gist.github.com/nomen-fictus/ffa91ce331362f24b4fe8d67aa44d4fa)

### Build log (tail)
```
checking for port... [not found]
checking for pkgutil... [not found]
checking for pkgadd... [not found]
checking for pacman... [not found]
checking for apk... [not found]
checking for pandoc... [not found]
checking for gmake... [not found]
checking for make... /nix/store/cdzpn0rdq810aknww3w9fy3wmw9ixr66-gnumake-4.4.1/bin/make
configure: Testing potential make at /nix/store/cdzpn0rdq810aknww3w9fy3wmw9ixr66-gnumake-4.4.1/bin/make, found using make in PATH
configure: Using GNU make at /nix/store/cdzpn0rdq810aknww3w9fy3wmw9ixr66-gnumake-4.4.1/bin/make (version: GNU Make 4.4.1)
checking if make --output-sync is supported... yes
checking for make --output-sync value... none, default
checking if find supports -delete... yes
checking what type of tar was found... gnu
checking that grep (/nix/store/28gpmx3z6ss3znd7fhmrzmvk3x5lnfbk-gnugrep-3.11/bin/grep) -Fx handles empty lines in the pattern list correctly... yes
checking for unzip... /nix/store/c9ankq44wixyl11szsg2g6c2rs008ny8-unzip-6.0/bin/unzip
checking for zip... [not found]
configure: error: Could not find required tool for ZIPEXE
configure exiting with result code 1
```
### Additional context

Overriding  both ```buildInputs``` and ```nativeBuildInputs``` by adding ```zip``` doesn't seem to help.

### Notify maintainers

@edwtjo

### Metadata

Please run `nix-shell -p nix-info --run "nix-info -m"` and paste the result.
```console
[user@system:~]$ nix-shell -p nix-info --run "nix-info -m"
 - system: `"x86_64-linux"`
 - host os: `Linux 6.6.31, NixOS, 24.05 (Uakari), 24.05pre-git`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.22.1`
 - channels(root): `"nixos-23.05"`
 - nixpkgs: `/nix/var/nix/profiles/per-user/root/channels/nixos`
```
---

Add a :+1: [reaction] to [issues you find important].

[reaction]: https://github.blog/2016-03-10-add-reactions-to-pull-requests-issues-and-comments/
[issues you find important]: https://github.com/NixOS/nixpkgs/issues?q=is%3Aissue+is%3Aopen+sort%3Areactions-%2B1-desc

---
GitHub: https://github.com/NixOS/nixpkgs/issues/314927
