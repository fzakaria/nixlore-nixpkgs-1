From: "nicoonoclaste" <nicoonoclaste@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/1] nixos/sudo: fix `security.sudo.package`
Date: Thu, 26 Oct 2023 00:05:18 +0000
Message-ID: <263475@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/263475
X-GitHub-Login: nicoonoclaste
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## Description of changes

Fix buggy handling of `security.sudo.package`, where the specified package would be used for
the suid wrappers (`sudo` and `sudoedit`) but not for `systemPackages`, causing pkgs' `sudo`
to be used instead for many executables (incl. `visudo`), the manpages, etc.

This bug has been present since the introduction of that option in d2dc0ae2033d1655a2011fc932bca5cd9c7bfe5b (Oct 2020)


## Things done

- Built on platform(s)
  - [x] x86_64-linux
  - [ ] aarch64-linux
- [x] Tested, as applicable:
  - NixOS test `sudo`
- [x] Fits [CONTRIBUTING.md](https://github.com/NixOS/nixpkgs/blob/master/CONTRIBUTING.md).

---
GitHub: https://github.com/NixOS/nixpkgs/pull/263475
base-commit: f9d4f5f23ce7ccb7ad91d6d2150e367baf7014f6
