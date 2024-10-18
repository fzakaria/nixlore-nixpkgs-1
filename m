From: "JakeHillion" <JakeHillion@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/2] scx_layered: init at 1.0.5
Date: Fri, 18 Oct 2024 12:53:48 +0000
Message-ID: <349533@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/349533
X-GitHub-Login: JakeHillion
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Add the `scx_layered` `sched_ext` scheduler to `nixpkgs`. We currently support `sched_ext` in `linuxPackages_testing` on `unstable`, but don't ship any userspace schedulers that can be used with it. This change ships one of the production ready schedulers, `scx_layered`, which classifies tasks on a system into multiple layers and applies different scheduling policies to each layer.

There are many schedulers in the `scx` repo but I think that it is best to package them separately. While several schedulers use `cargo` for the build and could be packaged with the rust toolchain, some are built with C and there is no strict requirement on which build systems can be used. Further, we may want to update the different schedulers separately in the future, so having separate packages makes this much easier.

Can be tested on NixOS with the unstable testing kernel:
```
jake@boron:~/ > uname -r
6.12.0-rc2
jake@boron:~/ > sudo scx_layered --run-example --stats 5
12:52:40 [INFO] CPUs: online/possible=16/16 nr_cores=8
12:52:40 [INFO] Layered Scheduler Attached. Run `scx_layered --monitor` for metrics.
###### Fri, 18 Oct 2024 13:52:41 +0100 ######
tot=      3 local=100.0 open_idle=66.67 affn_viol= 0.00 proc=1ms
busy=100.0 util=    0.6 load=     16.9 fallback_cpu=  1
excl_coll=0.00 excl_preempt=0.00 excl_idle=0.00 excl_wakeup=0.00
  batch    : util/frac=    0.0/  0.0 load/frac=     14.2/ 84.4 tasks=   107
             tot=      0 local= 0.00 wake/exp/reenq= 0.00/ 0.00/ 0.00
             xlayer_wake= 0.00 xlayer_rewake= 0.00
             keep/max/busy= 0.00/ 0.00/ 0.00 kick= 0.00 yield/ign= 0.00/    0
             open_idle= 0.00 mig= 0.00 xnuma_mig= 0.00 xllc_mig= 0.00 affn_viol= 0.00
             preempt/first/xllc/xnuma/idle/fail= 0.00/ 0.00/ 0.00/ 0.00/ 0.00/ 0.00 min_exec= 0.00/   0.00ms
             cpus=  2 [  0,  6] 00000101
  immediate: util/frac=    0.0/  0.0 load/frac=      0.0/  0.0 tasks=     0
             tot=      0 local= 0.00 wake/exp/reenq= 0.00/ 0.00/ 0.00
             xlayer_wake= 0.00 xlayer_rewake= 0.00
             keep/max/busy= 0.00/ 0.00/ 0.00 kick= 0.00 yield/ign= 0.00/    0
             open_idle= 0.00 mig= 0.00 xnuma_mig= 0.00 xllc_mig= 0.00 affn_viol= 0.00
             preempt/first/xllc/xnuma/idle/fail= 0.00/ 0.00/ 0.00/ 0.00/ 0.00/ 0.00 min_exec= 0.00/   0.00ms
             cpus= 12 [  0, 12] 0000fafa
             excl_coll= 0.00 excl_preempt= 0.00
  normal   : util/frac=    0.6/100.0 load/frac=      2.6/ 15.6 tasks=    41
             tot=      3 local=100.0 wake/exp/reenq= 0.00/ 0.00/ 0.00
             xlayer_wake= 0.00 xlayer_rewake= 0.00
             keep/max/busy= 0.00/ 0.00/ 0.00 kick= 0.00 yield/ign= 0.00/    0
             open_idle=66.67 mig=33.33 xnuma_mig= 0.00 xllc_mig= 0.00 affn_viol= 0.00
             preempt/first/xllc/xnuma/idle/fail= 0.00/ 0.00/ 0.00/ 0.00/ 0.00/ 0.00 min_exec=133.3/   0.52ms
             cpus=  2 [  0,  2] 00000404
^CEXIT: unregistered from user space
```
## Things done

- Built on platform(s)
  - [X] x86_64-linux
  - [ ] aarch64-linux
  - [ ] x86_64-darwin
  - [ ] aarch64-darwin
- For non-Linux: Is sandboxing enabled in `nix.conf`? (See [Nix manual](https://nixos.org/manual/nix/stable/command-ref/conf-file.html))
  - [ ] `sandbox = relaxed`
  - [X] `sandbox = true`
- [ ] Tested, as applicable:
  - [NixOS test(s)](https://nixos.org/manual/nixos/unstable/index.html#sec-nixos-tests) (look inside [nixos/tests](https://github.com/NixOS/nixpkgs/blob/master/nixos/tests))
  - and/or [package tests](https://github.com/NixOS/nixpkgs/blob/master/pkgs/README.md#package-tests)
  - or, for functions and "core" functionality, tests in [lib/tests](https://github.com/NixOS/nixpkgs/blob/master/lib/tests) or [pkgs/test](https://github.com/NixOS/nixpkgs/blob/master/pkgs/test)
  - made sure NixOS tests are [linked](https://github.com/NixOS/nixpkgs/blob/master/pkgs/README.md#linking-nixos-module-tests-to-a-package) to the relevant packages
- [ ] Tested compilation of all packages that depend on this change using `nix-shell -p nixpkgs-review --run "nixpkgs-review rev HEAD"`. Note: all changes have to be committed, also see [nixpkgs-review usage](https://github.com/Mic92/nixpkgs-review#usage)
- [X] Tested basic functionality of all binary files (usually in `./result/bin/`)
- [24.11 Release Notes](https://github.com/NixOS/nixpkgs/blob/master/nixos/doc/manual/release-notes/rl-2411.section.md) (or backporting [23.11](https://github.com/NixOS/nixpkgs/blob/master/nixos/doc/manual/release-notes/rl-2311.section.md) and [24.05](https://github.com/NixOS/nixpkgs/blob/master/nixos/doc/manual/release-notes/rl-2405.section.md) Release notes)
  - [ ] (Package updates) Added a release notes entry if the change is major or breaking
  - [ ] (Module updates) Added a release notes entry if the change is significant
  - [ ] (Module addition) Added a release notes entry if adding a new NixOS module
- [X] Fits [CONTRIBUTING.md](https://github.com/NixOS/nixpkgs/blob/master/CONTRIBUTING.md).

---

Add a :+1: [reaction] to [pull requests you find important].

[reaction]: https://github.blog/2016-03-10-add-reactions-to-pull-requests-issues-and-comments/
[pull requests you find important]: https://github.com/NixOS/nixpkgs/pulls?q=is%3Aopen+sort%3Areactions-%2B1-desc

---
GitHub: https://github.com/NixOS/nixpkgs/pull/349533
base-commit: 08b573cd047a557de48df7832d6aabf780869e14
