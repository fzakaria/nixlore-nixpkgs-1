From: "fatgoosee" <fatgoosee@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: systemdUkify: Missing dependency cryptography
Date: Tue, 31 Dec 2024 11:32:53 +0000
Message-ID: <369633@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/369633
X-GitHub-Login: fatgoosee
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## Issue description
When running `ukify genkey --secureboot-private-key=<path>.pam --secureboot-certificate=<path>.pam`: `ModuleNotFoundError: No module named 'cryptography'`, due to missing dependency `cryptography` in [systemd's default.nix](https://github.com/NixOS/nixpkgs/blob/4005c3ff7505313cbc21081776ad0ce5dfd7a3ce/pkgs/os-specific/linux/systemd/default.nix#L374C1-L374C94)
Discourse link: https://discourse.nixos.org/t/systemdukify-modulenotfounderror-no-module-named-cryptography/57904/12

### Steps to reproduce
configure `systemdUkify` in `environment.systemPackages`
run `ukify genkey --secureboot-private-key=PV.pam --secureboot-certificate=CERT.pam`

## Technical details

- system: `"x86_64"`
- host os: `Linux 6.6.66, NixOS, 25.05 (Warbler), 25.05.20241219.d70bd19
- multi-user?: `no`
- sandbox: `yes`
- version: `nix-env (Nix) 2.24.11`
- nixpkgs: `/nix/var/nix/profiles/per-user/root/channels/nixos`

---
GitHub: https://github.com/NixOS/nixpkgs/issues/369633
