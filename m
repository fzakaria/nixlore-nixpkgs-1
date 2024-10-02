From: "pbsds" <pbsds@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/1] nixos/test-driver: rewrite assert statements with debug info
Date: Wed, 02 Oct 2024 15:03:15 +0000
Message-ID: <345948@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/345948
X-GitHub-Login: pbsds
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I nerd-sniped myself while authoring https://github.com/NixOS/nixpkgs/pull/345891

This will rewrite `assert` statements to provide the actual values like in pytest.

tested by adding this change to this branch
```patch
diff --git a/nixos/tests/mihomo.nix b/nixos/tests/mihomo.nix
index 472d10050f7f..ea5562bcbd29 100644
--- a/nixos/tests/mihomo.nix
+++ b/nixos/tests/mihomo.nix
@@ -39,6 +39,6 @@ import ./make-test-python.nix ({ pkgs, ... }: {
     machine.fail("curl --fail --max-time 10 --proxy socks5://user:supervillain@localhost:7890 http://localhost")
 
     # Web UI
-    machine.succeed("curl --fail http://localhost:9090") == '{"hello":"clash"}'
+    assert machine.succeed("curl --fail http://localhost:9090") == '{"hello":"clash"}'
   '';
 })
```
`nom-build . -A nixosTests.mihomo` output:
```
vm-test-run-mihomo> machine: must succeed: curl --fail http://localhost:9090
vm-test-run-mihomo> machine #   % Total    % Received % Xferd  Average Speed   Time    Time     Time  Current
vm-test-run-mihomo> machine #                                  Dload  Upload   Total   Spent    Left  Speed
vm-test-run-mihomo> machine #   0     0    0     0    0     0      0      0 --:--:-- --:--:-- --:--:--     0100    19  100    19    0     0    908      0 --:--:-- --:--:-- --:--:--   950
vm-test-run-mihomo> (finished: must succeed: curl --fail http://localhost:9090, in 0.06 seconds)
vm-test-run-mihomo> cleanup
vm-test-run-mihomo> kill machine (pid 10)
vm-test-run-mihomo> qemu-kvm: terminating on signal 15 from pid 7 (/nix/store/h3i0acpmr8mrjx07519xxmidv8mpax4y-python3-3.12.5/bin/python3.12)
vm-test-run-mihomo> (finished: cleanup, in 0.01 seconds)
vm-test-run-mihomo> Traceback (most recent call last):
vm-test-run-mihomo>   File "/nix/store/dd4yvl932s1mw04fcfmbs2s4gy60vvfp-nixos-test-driver-1.1/bin/.nixos-test-driver-wrapped", line 9, in <module>
vm-test-run-mihomo>     sys.exit(main())
vm-test-run-mihomo>              ^^^^^^
vm-test-run-mihomo>   File "/nix/store/dd4yvl932s1mw04fcfmbs2s4gy60vvfp-nixos-test-driver-1.1/lib/python3.12/site-packages/test_driver/__init__.py", line 152, in main
vm-test-run-mihomo>     driver.run_tests()
vm-test-run-mihomo>   File "/nix/store/dd4yvl932s1mw04fcfmbs2s4gy60vvfp-nixos-test-driver-1.1/lib/python3.12/site-packages/test_driver/driver.py", line 177, in run_tests
vm-test-run-mihomo>     self.test_script()
vm-test-run-mihomo>   File "/nix/store/dd4yvl932s1mw04fcfmbs2s4gy60vvfp-nixos-test-driver-1.1/lib/python3.12/site-packages/test_driver/driver.py", line 169, in test_script
vm-test-run-mihomo>     exec(tests, symbols, None)
vm-test-run-mihomo>   File "<stdin>", line 15, in <module>
vm-test-run-mihomo> AssertionError: '{"hello":"mihomo"}\n' == '{"hello":"clash"}' 
```
## Things done

- Built on platform(s)
  - [ ] x86_64-linux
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
- [ ] Tested basic functionality of all binary files (usually in `./result/bin/`)
- [24.11 Release Notes](https://github.com/NixOS/nixpkgs/blob/master/nixos/doc/manual/release-notes/rl-2411.section.md) (or backporting [23.11](https://github.com/NixOS/nixpkgs/blob/master/nixos/doc/manual/release-notes/rl-2311.section.md) and [24.05](https://github.com/NixOS/nixpkgs/blob/master/nixos/doc/manual/release-notes/rl-2405.section.md) Release notes)
  - [ ] (Package updates) Added a release notes entry if the change is major or breaking
  - [ ] (Module updates) Added a release notes entry if the change is significant
  - [ ] (Module addition) Added a release notes entry if adding a new NixOS module
- [x] Fits [CONTRIBUTING.md](https://github.com/NixOS/nixpkgs/blob/master/CONTRIBUTING.md).

---

Add a :+1: [reaction] to [pull requests you find important].

[reaction]: https://github.blog/2016-03-10-add-reactions-to-pull-requests-issues-and-comments/
[pull requests you find important]: https://github.com/NixOS/nixpkgs/pulls?q=is%3Aopen+sort%3Areactions-%2B1-desc

---
GitHub: https://github.com/NixOS/nixpkgs/pull/345948
base-commit: 0cb8a47c862b6b0d4387bfd491574424eb252658
