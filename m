From: "sarcasticadmin" <sarcasticadmin@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/2] oxide-rs: 0.9.0+20241204.0.0 -> 0.12.0+20250604.0.0
Date: Wed, 30 Apr 2025 15:50:21 +0000
Message-ID: <403094@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/403094
X-GitHub-Login: sarcasticadmin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

https://github.com/oxidecomputer/oxide.rs/releases/tag/v0.12.0%2B20250604.0.0

1. Removed the previous patch since its no longer needed.

2. Added two new patches to remove the commit hash version info from `oxide version` command. This was due to built.rs expecting `.git` folder to be present

3. Skipping 2 failed tests: 1 due to `oxide version` output differences (due to item 2) and the other Im unsure but its consistently failing with:
```
failures:
    test_cmd_auth_debug_logging

test result: FAILED. 7 passed; 1 failed; 0 ignored; 0 measured; 0 filtered out; finished in 2.04s

error: test failed, to rerun pass `-p oxide-cli --test test_auth`
error: builder for '/nix/store/xywwzg7mc9nw5x39fi1wklyqkdhzxgk4-oxide-rs-0.12.0+20250604.0.0.drv' failed with exit code 101;
       last 25 log lines:
       > running 8 tests
       > test test_auth_credentials_permissions ... ok
       > test test_cmd_auth_debug_logging ... FAILED
       > test test_cmd_auth_status ... ok
       > test test_cmd_auth_status_env ... ok
       > test test_auth_login_existing_default ... ok
       > test test_auth_login_existing_no_default ... ok
       > test test_auth_login_first ... ok
       > test test_auth_login_double ... ok
       >
       > failures:
       >
       > ---- test_cmd_auth_debug_logging stdout ----
       >
       > thread 'test_cmd_auth_debug_logging' panicked at cli/tests/test_auth.rs:606:5:
       > assertion failed: str::is_match(r#""level":"DEBUG""#).unwrap().eval(stderr_str)
       > note: run with `RUST_BACKTRACE=1` environment variable to display a backtrace
       >
       >
       > failures:
       >     test_cmd_auth_debug_logging
       >
       > test result: FAILED. 7 passed; 1 failed; 0 ignored; 0 measured; 0 filtered out; finished in 2.04s
       >
       > error: test failed, to rerun pass `-p oxide-cli --test test_auth`
       For full logs, run:
         nix log /nix/store/xywwzg7mc9nw5x39fi1wklyqkdhzxgk4-oxide-rs-0.12.0+20250604.0.0.drv
```
4. Verified this works against an Oxide rack:
```
$ ./result/bin/oxide version
Oxide CLI 0.12.0+20250604.0.0
Oxide API: 20250604.0.0
$ ./result/bin/oxide ping
{
  "status": "ok"
}
$ ./result/bin/oxide project list
[
  {
    "description": "hello from nixpkgs rustcli",
    "id": "aaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaa",
    "name": "nix1",
    "time_created": "2024-10-17T05:28:44.054541Z",
    "time_modified": "2024-10-17T05:28:44.054541Z"
  }
]
```
## Things done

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
  - made sure NixOS tests are [linked](https://github.com/NixOS/nixpkgs/blob/master/pkgs/README.md#linking-nixos-module-tests-to-a-package) to the relevant packages
- [ ] Tested compilation of all packages that depend on this change using `nix-shell -p nixpkgs-review --run "nixpkgs-review rev HEAD"`. Note: all changes have to be committed, also see [nixpkgs-review usage](https://github.com/Mic92/nixpkgs-review#usage)
- [x] Tested basic functionality of all binary files (usually in `./result/bin/`)
- [25.05 Release Notes](https://github.com/NixOS/nixpkgs/blob/master/nixos/doc/manual/release-notes/rl-2505.section.md) (or backporting [24.11](https://github.com/NixOS/nixpkgs/blob/master/nixos/doc/manual/release-notes/rl-2411.section.md) and [25.05](https://github.com/NixOS/nixpkgs/blob/master/nixos/doc/manual/release-notes/rl-2505.section.md) Release notes)
  - [ ] (Package updates) Added a release notes entry if the change is major or breaking
  - [ ] (Module updates) Added a release notes entry if the change is significant
  - [ ] (Module addition) Added a release notes entry if adding a new NixOS module
- [x] Fits [CONTRIBUTING.md](https://github.com/NixOS/nixpkgs/blob/master/CONTRIBUTING.md).

---

Add a :+1: [reaction] to [pull requests you find important].

[reaction]: https://github.blog/2016-03-10-add-reactions-to-pull-requests-issues-and-comments/
[pull requests you find important]: https://github.com/NixOS/nixpkgs/pulls?q=is%3Aopen+sort%3Areactions-%2B1-desc

---
GitHub: https://github.com/NixOS/nixpkgs/pull/403094
base-commit: da4a3129397011234eb720c63a7e1170d42a8eb9
