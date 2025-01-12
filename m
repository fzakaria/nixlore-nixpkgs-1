From: "devurandom" <devurandom@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: python313Packages.rns: Using the RNode interface over BLE requires a the "bleak" module to be installed.
Date: Sun, 12 Jan 2025 01:16:17 +0000
Message-ID: <373080@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/373080
X-GitHub-Login: devurandom
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## Describe the bug

rnsd (Reticulum) cannot connect to Bluetooth devices.

## Steps to reproduce

Steps to reproduce the behavior:

1. `pkgs.python313Packages = [ pkgs.python313Packages.rns ]`
2. Configure an interface with `type = RNodeInterface` and `port = ble://ma:ca:dd:re:ss` (see https://reticulum.network/manual/interfaces.html#rnode-lora-interface)
4. Observe error:
```
[2025-01-12 02:10:02] [Notice] Opening BLE connection for RNodeInterface[RNode LoRa Interface]...
[2025-01-12 02:10:02] [Critical] Using the RNode interface over BLE requires a the "bleak" module to be installed.
[2025-01-12 02:10:02] [Critical] You can install one with the command: python3 -m pip install bleak
```
## Expected behavior

`rnsd` with `port = ble://...` connects to the Bluetooth device.

## Screenshots

## Additional context

## Metadata

 - system: `"x86_64-linux"`
 - host os: `Linux 6.12.8, NixOS, 25.05 (Warbler), 25.05.20250108.bffc22e`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.24.11`
 - channels(root): `"nixos"`
 - nixpkgs: `/nix/store/v0g0bxsd5gw6k0jz2855f8h7l1218925-source`

## Notify maintainers

@fabaff, @qbit

---

Note for maintainers: Please tag this issue in your PR.

---

Add a :+1: [reaction] to [issues you find important].

[reaction]: https://github.blog/2016-03-10-add-reactions-to-pull-requests-issues-and-comments/
[issues you find important]: https://github.com/NixOS/nixpkgs/issues?q=is%3Aissue+is%3Aopen+sort%3Areactions-%2B1-desc

---
GitHub: https://github.com/NixOS/nixpkgs/issues/373080
