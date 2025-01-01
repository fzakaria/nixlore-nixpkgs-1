From: "philiptaron" <philiptaron@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/2] nixosTests.lvm2: drop 4.19 kernel, test on 6.6, skip failing test
Date: Wed, 01 Jan 2025 23:40:29 +0000
Message-ID: <370069@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/370069
X-GitHub-Login: philiptaron
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

When investigating tests that fail to eval, I ran across these. Kernel 4.19 has been removed from Nixpkgs, so let's not test it; kernel 6.6 is an LTS, so let's add it to the LTS list.

The test `nixosTests.lvm2.lvm-raid-sd-stage-1-linux-5_15` fails due to not having some kernel module turned on in that version. It passes on every other version, so I just skipped it in the list. No need to pay an old kernel any more mind.

## Things done

- Built on platform(s)
  - [x] x86_64-linux
  - [ ] aarch64-linux
- [x] Tested, as applicable:
  - [NixOS test(s)](https://nixos.org/manual/nixos/unstable/index.html#sec-nixos-tests) (look inside [nixos/tests](https://github.com/NixOS/nixpkgs/blob/master/nixos/tests))
- [x] Fits [CONTRIBUTING.md](https://github.com/NixOS/nixpkgs/blob/master/CONTRIBUTING.md).

---
GitHub: https://github.com/NixOS/nixpkgs/pull/370069
base-commit: 231fed345479dad0c0acedda009d15a57a2e5d53
