From: "qbisi" <qbisi@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/1] nixos/mptcpd: generate config declaratively
Date: Fri, 04 Apr 2025 00:46:20 +0000
Message-ID: <395893@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/395893
X-GitHub-Login: qbisi
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## Summary

- generate `/etc/mptcpd/mptcpd.conf` declaratively from `services.mptcpd.settings`
- keep mptcpd compiled to read `/etc/mptcpd/mptcpd.conf`, while redirecting upstream's installed sample config to `$TMPDIR` during package install
- enable the packaged `mptcp.service` and restart it when the generated config changes
- disable NetworkManager MPTCP endpoint management when mptcpd is enabled

## Motivation

mptcpd reads a compiled-in system config path. In Nixpkgs, the package should not install files into the real `/etc`, and on NixOS the module should own the runtime config under `/etc`.

This replaces the earlier command-line flag approach with a generated INI config file. The package still configures `--sysconfdir=/etc` so the daemon looks in the expected runtime location, but `pkgsysconfdir` is redirected to `$TMPDIR` during install because the NixOS module provides the actual config file.

## Testing

- `nixfmt pkgs/by-name/mp/mptcpd/package.nix nixos/modules/services/networking/mptcpd.nix`
- `git diff --check`
- `nix-build /home/qbisi/nixpkgs -A mptcpd --no-out-link`
- evaluated a minimal NixOS config with `services.mptcpd.enable = true`
- checked the built package has no `$out/etc`
- checked the built binary still contains `/etc/mptcpd/mptcpd.conf`

## Things done

- Built on platform(s)
  - [ ] x86_64-linux
  - [x] aarch64-linux
  - [ ] x86_64-darwin
  - [ ] aarch64-darwin
- For non-Linux: Is sandboxing enabled in `nix.conf`?
  - [ ] `sandbox = relaxed`
  - [ ] `sandbox = true`
- [x] Tested, as applicable:
  - package build with `nix-build -A mptcpd --no-out-link`
  - module evaluation for `services.mptcpd.enable = true`
- [ ] Tested compilation of all packages that depend on this change using `nix-shell -p nixpkgs-review --run "nixpkgs-review rev HEAD"`
- [ ] Tested basic functionality of all binary files
- [ ] Added a release notes entry if the change is major or breaking
- [x] Fits CONTRIBUTING.md

---
GitHub: https://github.com/NixOS/nixpkgs/pull/395893
base-commit: 6d8dcc7f5a4c7e4dbd2cb28609751c2241729e25
