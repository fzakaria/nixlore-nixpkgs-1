From: "gador" <gador@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Kernel 6.6.57+ io_uring stall ("yarn install takes indefinitely")
Date: Mon, 04 Nov 2024 20:41:09 +0000
Message-ID: <353709@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/353709
X-GitHub-Login: gador
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Update:

The root cause is due to a linux kernel regression on the _build_ system. The affected kernels are:
>- 6.6.56: succeeds
>- 6.6.57: fails
>- 6.6.58: fails
>- 6.6.59: fails
>- 6.6.59 (with f4ce3b5 reverted): succeeds
>- 6.11.6: succeeds

and the first one landed in nix in 0e4c64ff9cef5800c6a3f4838c66a918ceb61398

This kernel regression causes `npm` and `yarn` to hang and be unkillable.

It has nothing to do with nix sandboxing, as I've first suspected.

---

### Describe the bug

Currently `yarn install` hangs at the step `linking dependencies...`

### Steps To Reproduce
Steps to reproduce the behavior:
1.Try to build `pgadmin4` on master
2.Wait for `linking dependencies...`
3. ...

or just run `nix build  github:nixos/nixpkgs/71e91c409d1e654808b2621f28a327acfdad8dc2#pgadmin --rebuild`

### Expected behavior
`yarn install` should continue with the install process

### Additional context
I've noticed this issue on an unrelated small bugfix in `pgadmin4` which caused a rebuild, which did not work. (#353092). Ofborg worked just fine, which is why I merged this small fix, but the package never did build on my system. Neither does it currently on hydra (See e.g. https://hydra.nixos.org/build/277185860/nixlog/1)

I'm not sure what changed, since nothing substantially changed on the package. I've also tried to re-run the update script which resulted in exactly the same `yarn.lock`.

Running `strace` or `lsof` did not result in any trace of the issue.

Also, interestingly, running `--check` on an older `nixos-unstable` `pgadmin4` derivation fails to build at the same step.

Is there anything in the nix builder, which changed sandbox or build behavior which stalled `yarn` ?
I've looked at https://github.com/NixOS/nix/pull/10312 which changed stuff related to the sandbox and found an old unpatched nix version in `24.05` (which is running nix version 2.18.2 which according to https://github.com/NixOS/nix/security/advisories/GHSA-q82p-44mg-mgh5 hasn't been fixed, yet) and it does compile the current `pgadmin4` just fine!

This does not work with a patched nix version (doesn't matter whether its 2.18.4 or newer)

So the patch to fix the build-dir seems to have broken at least pgadmin.

### Notify maintainers

@roberth

### Metadata

---

Add a :+1: [reaction] to [issues you find important].

[reaction]: https://github.blog/2016-03-10-add-reactions-to-pull-requests-issues-and-comments/
[issues you find important]: https://github.com/NixOS/nixpkgs/issues?q=is%3Aissue+is%3Aopen+sort%3Areactions-%2B1-desc

---
GitHub: https://github.com/NixOS/nixpkgs/issues/353709
