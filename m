From: "euank" <euank@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/1] nixos/tests: add postgresql wal2json test
Date: Mon, 27 May 2024 14:03:29 +0000
Message-ID: <315095@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/315095
X-GitHub-Login: euank
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## Description of changes

This test should ensure wal2json functions.
I'm planning to upgrade wal2json, so it seems nice to have a test here.

It passes on my machine.



## Things done

I ran the following:

```
$ nix-build . -A nixosTests.postgresql-wal2json
/nix/store/hqp31blx38g37rqsfajiigl94as4zk3k-vm-test-run-postgresql-wa2json-postgresql_12
/nix/store/qs4yrdpyzcf9c8qx20wwzzk1ixnjv7kk-vm-test-run-postgresql-wa2json-postgresql_12_jit
/nix/store/2cfkybszringm02mx6cx4m04vlfj8fjq-vm-test-run-postgresql-wa2json-postgresql_13
/nix/store/c59k58w1kf4mwjmsz0bbmx7s05ksb5kw-vm-test-run-postgresql-wa2json-postgresql_13_jit
/nix/store/1vcxnhy8pgnlakf53nvhyl5bm82yxilm-vm-test-run-postgresql-wa2json-postgresql_14
/nix/store/ddpnc47ip50mk3sk0ayjk4da21llbmnz-vm-test-run-postgresql-wa2json-postgresql_14_jit
/nix/store/zjafi0yx8spj40wy4x26qsdxns33vw13-vm-test-run-postgresql-wa2json-postgresql_15
/nix/store/a19lmbhbjw9wsjj6cv8n51rh81m1ai9f-vm-test-run-postgresql-wa2json-postgresql_15_jit
/nix/store/gs5xjg09h13781fzs6wpns2n22ilylzs-vm-test-run-postgresql-wa2json-postgresql_16
/nix/store/fpdbxqq5j31vp8l8xid1k048ffg92i69-vm-test-run-postgresql-wa2json-postgresql_16_jit
```

- Built on platform(s)
  - [x] x86_64-linux
  - [ ] aarch64-linux
  - [ ] x86_64-darwin
  - [ ] aarch64-darwin
- For non-Linux: Is sandboxing enabled in `nix.conf`? (See [Nix manual](https://nixos.org/manual/nix/stable/command-ref/conf-file.html))
  - [ ] `sandbox = relaxed`
  - [ ] `sandbox = true`
- [ ] Tested, as applicable:
  - [NixOS test(s)](https://nixos.org/manual/nixos/unstable/index.html#sec-nixos-tests) (look inside [nixos/tests](https://github.com/NixOS/nixpkgs/blob/master/nixos/tests))
  - and/or [package tests](https://github.com/NixOS/nixpkgs/blob/master/pkgs/README.md#package-tests)
  - or, for functions and "core" functionality, tests in [lib/tests](https://github.com/NixOS/nixpkgs/blob/master/lib/tests) or [pkgs/test](https://github.com/NixOS/nixpkgs/blob/master/pkgs/test)
  - made sure NixOS tests are [linked](https://nixos.org/manual/nixpkgs/unstable/#ssec-nixos-tests-linking) to the relevant packages
- [ ] Tested compilation of all packages that depend on this change using `nix-shell -p nixpkgs-review --run "nixpkgs-review rev HEAD"`. Note: all changes have to be committed, also see [nixpkgs-review usage](https://github.com/Mic92/nixpkgs-review#usage)
- [ ] Tested basic functionality of all binary files (usually in `./result/bin/`)
- [24.11 Release Notes](https://github.com/NixOS/nixpkgs/blob/master/nixos/doc/manual/release-notes/rl-2411.section.md) (or backporting [23.11](https://github.com/NixOS/nixpkgs/blob/master/nixos/doc/manual/release-notes/rl-2311.section.md) and [24.05](https://github.com/NixOS/nixpkgs/blob/master/nixos/doc/manual/release-notes/rl-2405.section.md) Release notes)
  - [ ] (Package updates) Added a release notes entry if the change is major or breaking
  - [ ] (Module updates) Added a release notes entry if the change is significant
  - [ ] (Module addition) Added a release notes entry if adding a new NixOS module
- [x] Fits [CONTRIBUTING.md](https://github.com/NixOS/nixpkgs/blob/master/CONTRIBUTING.md).

---
GitHub: https://github.com/NixOS/nixpkgs/pull/315095
base-commit: 864bb34b789741db464abf18e96d321a61ad7204
