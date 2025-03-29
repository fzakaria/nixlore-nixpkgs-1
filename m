From: "sinrohit" <sinrohit@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Build failure: python312Packages.clickhouse-connect
Date: Sat, 29 Mar 2025 17:39:43 +0000
Message-ID: <394381@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/394381
X-GitHub-Login: sinrohit
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Nixpkgs version

- Unstable (25.05)

### Steps to reproduce

`nix-build -A python312Packages.clickhouse-connect`

The above command should fail.

### Can Hydra reproduce this build failure?

Yes, Hydra can reproduce this build failure.

### Link to Hydra build job

https://hydra.nixos.org/eval/1813951?filter=python312Packages.clickhouse-connect&compare=1813930&full=

### Relevant log output

```console

Finished executing setuptoolsBuildPhase
Running phase: installPhase
Executing pypaInstallPhase
Successfully installed clickhouse_connect-0.8.14-cp312-cp312-macosx_11_0_arm64.whl
Finished executing pypaInstallPhase
Running phase: pythonOutputDistPhase
Executing pythonOutputDistPhase
Finished executing pythonOutputDistPhase
Running phase: fixupPhase
checking for references to /private/tmp/nix-build-python3.12-clickhouse-connect-0.8.14.drv-0/ in /nix/store/9xwrdqsjpvn69i38y5iid5zpl5ag9y85-python3.12-clickhouse-connect-0.8.14...
patching script interpreter paths in /nix/store/9xwrdqsjpvn69i38y5iid5zpl5ag9y85-python3.12-clickhouse-connect-0.8.14
stripping (with command strip and flags -S) in  /nix/store/9xwrdqsjpvn69i38y5iid5zpl5ag9y85-python3.12-clickhouse-connect-0.8.14/lib
checking for references to /private/tmp/nix-build-python3.12-clickhouse-connect-0.8.14.drv-0/ in /nix/store/psmy9cm9mqnrs05hv0zxjzmb77ppw7yx-python3.12-clickhouse-connect-0.8.14-dist...
patching script interpreter paths in /nix/store/psmy9cm9mqnrs05hv0zxjzmb77ppw7yx-python3.12-clickhouse-connect-0.8.14-dist
Executing pythonRemoveTestsDir
Finished executing pythonRemoveTestsDir
Running phase: installCheckPhase
no Makefile or custom installCheckPhase, doing nothing
Running phase: pythonCatchConflictsPhase
Running phase: pythonRemoveBinBytecodePhase
Running phase: pythonImportsCheckPhase
Executing pythonImportsCheckPhase
Check whether the following modules can be imported: clickhouse_connect clickhouse_connect.driverc.buffer clickhouse_connect.driverc.dataconv clickhouse_connect.driverc.npconv
Running phase: pytestCheckPhase
Executing pytestCheckPhase
Disabled tests path glob "tests/tls" does not match any paths. Aborting
```

### Additional context

_No response_

### System metadata

```
❯ nix-shell -p nix-info --run "nix-info -m"
 - system: `"aarch64-darwin"`
 - host os: `Darwin 24.3.0, macOS 15.3.1`
 - multi-user?: `yes`
 - sandbox: `no`
 - version: `nix-env (Nix) 2.24.12`
 - nixpkgs: `/nix/store/brjzz8wv5k09bq0yrvhc1j4hd8677k21-source`
```

### Notify maintainers

@cpcloud 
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
GitHub: https://github.com/NixOS/nixpkgs/issues/394381
