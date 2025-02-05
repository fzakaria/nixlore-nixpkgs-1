From: "Pleune" <Pleune@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Build failure: gitMinimal
Date: Wed, 05 Feb 2025 16:58:26 +0000
Message-ID: <379657@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/379657
X-GitHub-Login: Pleune
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Nixpkgs version

Please select a version.

### Steps to reproduce

1. run `nix build --rebuild nixpkgs#gitMinimal`
2. Observe occasional test failures around half of the time. Usually in `t5319-milti-pack-index.sh`, but sometimes in other files.



### Can Hydra reproduce this build failure?

No, Hydra cannot reproduce this build failure.

### Link to Hydra build job

_No response_

### Relevant log output

```console
error: builder for '/nix/store/pagqjk3pc64wf139sd0wq9wdrrf64phl-git-minimal-2.47.1.drv' failed with exit code 2;
       last 25 log lines:
       > unit-tests/bin/t-reftable-record ................... ok
       > unit-tests/bin/t-strcmp-offset ..................... ok
       > unit-tests/bin/t-reftable-readwrite ................ ok
       > unit-tests/bin/t-trailer ........................... ok
       > unit-tests/bin/t-urlmatch-normalization ............ ok
       > unit-tests/bin/unit-tests .......................... ok
       > t9901-git-web--browse.sh ........................... ok
       > unit-tests/bin/t-reftable-stack .................... ok
       > t9850-shell.sh ..................................... ok
       > t9903-bash-prompt.sh ............................... ok
       > t9300-fast-import.sh ............................... ok
       > t9301-fast-import-notes.sh ......................... ok
       > t7112-reset-submodule.sh ........................... ok
       > t7610-mergetool.sh ................................. ok
       >
       > Test Summary Report
       > -------------------
       > t5319-multi-pack-index.sh                        (Wstat: 256 (exited 1) Tests: 93 Failed: 1)
       >   Failed test:  13
       >   Non-zero exit status: 1
       > Files=1022, Tests=29894, 79 wallclock secs ( 4.89 usr  1.48 sys + 233.48 cusr 391.49 csys = 631.34 CPU)
       > Result: FAIL
       > make[1]: *** [Makefile:73: prove] Error 1
       > make[1]: Leaving directory '/build/git-2.47.1/t'
       > make: *** [Makefile:3273: test] Error 2
       For full logs, run 'nix log /nix/store/pagqjk3pc64wf139sd0wq9wdrrf64phl-git-minimal-2.47.1.drv'.

error: builder for '/nix/store/pagqjk3pc64wf139sd0wq9wdrrf64phl-git-minimal-2.47.1.drv' failed with exit code 2;
       last 25 log lines:
       > unit-tests/bin/t-reftable-readwrite ................ ok
       > unit-tests/bin/t-strcmp-offset ..................... ok
       > unit-tests/bin/t-trailer ........................... ok
       > unit-tests/bin/t-urlmatch-normalization ............ ok
       > unit-tests/bin/unit-tests .......................... ok
       > t9210-scalar.sh .................................... ok
       > unit-tests/bin/t-reftable-stack .................... ok
       > t9901-git-web--browse.sh ........................... ok
       > t9850-shell.sh ..................................... ok
       > t9903-bash-prompt.sh ............................... ok
       > t9300-fast-import.sh ............................... ok
       > t9301-fast-import-notes.sh ......................... ok
       > t7112-reset-submodule.sh ........................... ok
       > t7610-mergetool.sh ................................. ok
       >
       > Test Summary Report
       > -------------------
       > t2200-add-update.sh                              (Wstat: 256 (exited 1) Tests: 19 Failed: 1)
       >   Failed test:  16
       >   Non-zero exit status: 1
       > Files=1022, Tests=29894, 79 wallclock secs ( 4.84 usr  1.46 sys + 232.42 cusr 391.32 csys = 630.04 CPU)
       > Result: FAIL
       > make[1]: *** [Makefile:73: prove] Error 1
       > make[1]: Leaving directory '/build/git-2.47.1/t'
       > make: *** [Makefile:3273: test] Error 2
       For full logs, run 'nix log /nix/store/pagqjk3pc64wf139sd0wq9wdrrf64phl-git-minimal-2.47.1.drv'.
```

### Additional context

My builds are failing my my machine running zfs (with no reported errors ever). My WSL NixOS install can't seem to reproduce any failures, and is running on nearly the exact same hardware except for ram and hard drives. At least one test seems to fail about half of the time. Only sometimes I can see in my systemd logs that the git process has segfaulted. After building git in a Debian container on the same host, I cannot reproduce the error there either.

It's possible this is an upstream bug? but so far I have only reproduced it on nixos.

### System metadata

 - system: `"x86_64-linux"`
 - host os: `Linux 6.12.11, NixOS, 25.05 (Warbler), 25.05.20250201.3a22805`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.25.5`
 - channels(root): `"nixos-24.05"`
 - nixpkgs: `/etc/nix/inputs/nixpkgs`

### Notify maintainers

@primeos @wmertens @globin @kashw2 
---

**Note for maintainers:** Please tag this issue in your pull request description. (i.e. `Resolves #ISSUE`.)


### I assert that this issue is relevant for Nixpkgs

- [x] I assert that this is a bug and not a support request.
- [x] I assert that this is not a [duplicate of an existing issue](https://github.com/NixOS/nixpkgs/issues?q=is%3Aopen+is%3Aissue+label%3A%220.kind%3A+build+failure%22). 
- [x] I assert that I have read the [NixOS Code of Conduct](https://github.com/NixOS/.github/blob/master/CODE_OF_CONDUCT.md) and agree to abide by it.

### Is this issue important to you?

Add a :+1: [reaction] to [issues you find important].

[reaction]: https://github.blog/2016-03-10-add-reactions-to-pull-requests-issues-and-comments/
[issues you find important]: https://github.com/NixOS/nixpkgs/issues?q=is%3Aissue+is%3Aopen+sort%3Areactions-%2B1-desc

---
GitHub: https://github.com/NixOS/nixpkgs/issues/379657
