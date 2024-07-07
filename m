From: "scottbot95" <scottbot95@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Overlays have incorrect `stdenv.hostPlatform` starting in NixOS 24.05
Date: Sun, 07 Jul 2024 17:22:08 +0000
Message-ID: <325318@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/325318
X-GitHub-Login: scottbot95
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Describe the bug
Starting with NixOS 24.05, the value of `prev.stdenv.hostPlatform.system` will fall back to `i686-linux` when the actual host platform is set to `x86_64-linux` when building NixOS configuration.

### Steps To Reproduce
Steps to reproduce the behavior:
1. Create simple flake with `nixpkgs` input using at least NixOS 24.05
2. Within a `nix repl`:
   1. Run: `nixosSystem = module: inputs.nixpkgs.lib.nixosSystem { system = "x86_64-linux"; modules = [ module ]; }`
   1. Run: `nixosConfig = nixosSystem { nixpkgs.overlays = [(_final: prev: builtins.trace prev.stdenv.hostPlatform.system {})]; }`
   1. Run: `nixosConfig.config.system.build.toplevel`
   1. Observe that `trace: x86_64-linux` gets printed several times, however at some point it switches to `trace: i686-linux` and prints that many more times

### Expected behavior
All invocations of of the overlay should have `stdenv.hostPlatform` set correctly to the system provided in the call to `nixosSystem`

### Additional context
From my poking around with this I have found the following:
- It is unique to rendering a full NixOS configuration
  - Doing `import inputs.nixpkgs { overlays = [(_final: prev: builtins.trace prev.stdenv.hostPlatform.system {})]; }.hello` works correctly and only prints the actual host system
  - Even following the repro steps but doing `nixosConfig.config` as the last step to force evaluation of the overlays only prints the correct system
- Issue started occurring in NixOS 24.05 and is still present in NixOS-unstable. Repro steps correctly print "x86_64-linux" the entire time when using NixOS 23.11 for flake input.
- Using `aarch64-linux` as the system seems to work as expected. Not sure what to make of this. Maybe it's trying to "downgrade" the architecture to 32 bit but can't for ARM?

### Notify maintainers

Issue appears to be at a fair low-level within NixOS itself (or perhaps the module/overlay system?). Not sure who to put here

### Metadata
Please run `nix-shell -p nix-info --run "nix-info -m"` and paste the result.
```console
$ nix-shell -p nix-info --run "nix-info -m"
 - system: `"x86_64-linux"`
 - host os: `Linux 5.15.133.1-microsoft-standard-WSL2, NixOS, 24.05 (Uakari), 24.05.20240704.c0d0be0`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.18.4`
 - channels(root): `"nixos-23.11, nixos-wsl"`
 - nixpkgs: `/home/scott/.nix-defexpr/channels/nixpkgs`
```
(note I have tested this on a number of different nix versions and host OSs/architecture. The only commonality seems to be what version of NixOS I am using in the flake input)

---

Add a :+1: [reaction] to [issues you find important].

[reaction]: https://github.blog/2016-03-10-add-reactions-to-pull-requests-issues-and-comments/
[issues you find important]: https://github.com/NixOS/nixpkgs/issues?q=is%3Aissue+is%3Aopen+sort%3Areactions-%2B1-desc

---
GitHub: https://github.com/NixOS/nixpkgs/issues/325318
