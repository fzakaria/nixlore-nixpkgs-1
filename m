From: "jwillikers" <jwillikers@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: PipeWire: disabling libcamera support removes required dependency on libdrm
Date: Sun, 03 Mar 2024 17:54:26 +0000
Message-ID: <293060@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/293060
X-GitHub-Login: jwillikers
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Describe the bug
A clear and concise description of what the bug is.

PipeWire only pulls in the libdrm package when libcameraSupport is enabled. Disabling libcameraSupport removes the libdrm dependency which is still required to build the examples. Looking at the PipeWire build system, there doesn't actually appear to be any direct dependency on libdrm for libcamera, only for the examples and the Vulkan SPA plugin in version 1.0.3.
```
Run-time dependency libdrm found: NO (tried pkgconfig)

spa/plugins/vulkan/meson.build:9:6: ERROR: Dependency "libdrm" not found, tried pkgconfig
```
### Steps To Reproduce

Steps to reproduce the behavior:

Enable libcameraSupport and attempt to build the PipeWire package.
```
cd pkgs/development/libraries/pipewire/
nix-build --expr '(import <nixpkgs> {}).callPackage ./default.nix { libcameraSupport=false; }' 
```
### Expected behavior

The package should build.

### Notify maintainers

@Kranzes @k900

### Metadata
```console
[user@system:~]$ nix-shell -p nix-info --run "nix-info -m"
this path will be fetched (0.00 MiB download, 0.00 MiB unpacked):
  /nix/store/w3cx1ir83mgri4ypsix0121v0mykhqk1-nix-info
copying path '/nix/store/w3cx1ir83mgri4ypsix0121v0mykhqk1-nix-info' from 'https://cache.nixos.org'...
 - system: `"x86_64-linux"`
 - host os: `Linux 6.7.6-200.fc39.x86_64, Fedora Linux, 39.20240301.0 (Sericea), nobuild`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.20.3`
 - nixpkgs: `/nix/store/fpr5fsl88azrdsbzjpfq2hk307bbr7cm-source`
```
---

Add a :+1: [reaction] to [issues you find important].

[reaction]: https://github.blog/2016-03-10-add-reactions-to-pull-requests-issues-and-comments/
[issues you find important]: https://github.com/NixOS/nixpkgs/issues?q=is%3Aissue+is%3Aopen+sort%3Areactions-%2B1-desc

---
GitHub: https://github.com/NixOS/nixpkgs/issues/293060
