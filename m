From: "philiptaron" <philiptaron@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/1] nixos/tor: fix eval take three
Date: Wed, 01 Jan 2025 22:46:05 +0000
Message-ID: <370063@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/370063
X-GitHub-Login: philiptaron
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This time I looked through all the symbols in `lib`, and verified that each instance in `nixos/modules/services/security/tor.nix` had a `lib.` before it for each one of those symbols. `filter` was the missing one.

The `nixosTests.tor` continues to pass. It doesn't cover all the cases, sadly.

Previously:

- https://github.com/NixOS/nixpkgs/pull/369233
- https://github.com/NixOS/nixpkgs/pull/369869
- https://github.com/NixOS/nixpkgs/pull/370042

## Things done

- Built on platform(s)
  - [x] x86_64-linux
  - [ ] aarch64-linux
- [x] Tested, as applicable:
  - [NixOS test(s)](https://nixos.org/manual/nixos/unstable/index.html#sec-nixos-tests) (look inside [nixos/tests](https://github.com/NixOS/nixpkgs/blob/master/nixos/tests))
- [x] Fits [CONTRIBUTING.md](https://github.com/NixOS/nixpkgs/blob/master/CONTRIBUTING.md).

---
GitHub: https://github.com/NixOS/nixpkgs/pull/370063
base-commit: 3896cf798aa7e0e9707dca9e0ccdc1338e8dba14
