From: "commiterate" <commiterate@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Build failure: mimir-2.16.0 (Darwin only)
Date: Tue, 15 Apr 2025 02:29:13 +0000
Message-ID: <398744@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/398744
X-GitHub-Login: commiterate
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Nixpkgs version

- Unstable (25.05)

### Steps to reproduce

Nixpkgs revision: `2631b0b7abcea6e640ce31cd78ea58910d31e650`

On an `aarch64-darwin` machine:

```shell
nix-build -A mimir
```

Was succeeding previously on a month-old Nixpkgs revision with 2.15.1: `a84ebe20c6bc2ecbcfb000a50776219f48d134cc`

### Can Hydra reproduce this build failure?

Yes, Hydra can reproduce this build failure.

### Link to Hydra build job

No successful Hydra builds for Darwin recently:

- https://hydra.nixos.org/job/nixos/trunk-combined/nixpkgs.mimir.aarch64-darwin
- https://hydra.nixos.org/job/nixos/trunk-combined/nixpkgs.mimir.x86_64-darwin

### Relevant log output

`nix-build -A mimir`

```console
error: builder for '/nix/store/b58yd2n800fkb8ihlpzc3ml7gcrg4ka1-mimir-2.16.0.drv' failed with exit code 1;
       last 14 log lines:
       > Running phase: unpackPhase
       > unpacking source archive /nix/store/7kr5dcyxj7z423rfm4cqvmzlaqm3abf7-source
       > source root is source
       > unpackPhase completed in 46 seconds
       > Running phase: patchPhase
       > Running phase: updateAutotoolsGnuConfigScriptsPhase
       > Running phase: configurePhase
       > Running phase: buildPhase
       > Building subPackage ./cmd/mimir
       > # github.com/grafana/mimir/cmd/mimir
       > /nix/store/jp3z5jp9gaxsw7fdzbqn29aabmrxq62j-go-1.24.1/share/go/pkg/tool/darwin_arm64/link: running clang failed: exit status 1
       > /nix/store/5qawh29l2yhzj0l9a7ybbb3nzwkpis4a-clang-wrapper-19.1.7/bin/clang -arch arm64 -Wl,-S -Wl,-x -o $WORK/b001/exe/a.out -Qunused-arguments /private/tmp/nix-build-mimir-2.16.0.drv-0/go-link-1667835289/go.o /private/tmp/nix-build-mimir-2.16.0.drv-0/go-link-1667835289/000000.o /private/tmp/nix-build-mimir-2.16.0.drv-0/go-link-1667835289/000001.o /private/tmp/nix-build-mimir-2.16.0.drv-0/go-link-1667835289/000002.o /private/tmp/nix-build-mimir-2.16.0.drv-0/go-link-1667835289/000003.o /private/tmp/nix-build-mimir-2.16.0.drv-0/go-link-1667835289/000004.o /private/tmp/nix-build-mimir-2.16.0.drv-0/go-link-1667835289/000005.o /private/tmp/nix-build-mimir-2.16.0.drv-0/go-link-1667835289/000006.o /private/tmp/nix-build-mimir-2.16.0.drv-0/go-link-1667835289/000007.o /private/tmp/nix-build-mimir-2.16.0.drv-0/go-link-1667835289/000008.o /private/tmp/nix-build-mimir-2.16.0.drv-0/go-link-1667835289/000009.o /private/tmp/nix-build-mimir-2.16.0.drv-0/go-link-1667835289/000010.o /private/tmp/nix-build-mimir-2.16.0.drv-0/go-link-1667835289/000011.o /private/tmp/nix-build-mimir-2.16.0.drv-0/go-link-1667835289/000012.o -O2 -g -lresolv -O2 -g -framework CoreFoundation -framework CoreFoundation -framework Security -static
       > ld: library not found for -lcrt0.o
       > clang: error: linker command failed with exit code 1 (use -v to see invocation)
       For full logs, run 'nix log /nix/store/b58yd2n800fkb8ihlpzc3ml7gcrg4ka1-mimir-2.16.0.drv'.
error: 1 dependencies of derivation '/nix/store/cs7w89wxkgarsx329q8rvg3a0l753dph-nix-shell-env.drv' failed to build
```

`nix log /nix/store/b58yd2n800fkb8ihlpzc3ml7gcrg4ka1-mimir-2.16.0.drv`

```console
Running phase: unpackPhase
@nix { "action": "setPhase", "phase": "unpackPhase" }
unpacking source archive /nix/store/7kr5dcyxj7z423rfm4cqvmzlaqm3abf7-source
source root is source
Running phase: patchPhase
@nix { "action": "setPhase", "phase": "patchPhase" }
Running phase: updateAutotoolsGnuConfigScriptsPhase
@nix { "action": "setPhase", "phase": "updateAutotoolsGnuConfigScriptsPhase" }
Running phase: configurePhase
@nix { "action": "setPhase", "phase": "configurePhase" }
Running phase: buildPhase
@nix { "action": "setPhase", "phase": "buildPhase" }
Building subPackage ./cmd/mimir
# github.com/grafana/mimir/cmd/mimir
/nix/store/jp3z5jp9gaxsw7fdzbqn29aabmrxq62j-go-1.24.1/share/go/pkg/tool/darwin_arm64/link: running clang failed: exit status 1
/nix/store/5qawh29l2yhzj0l9a7ybbb3nzwkpis4a-clang-wrapper-19.1.7/bin/clang -arch arm64 -Wl,-S -Wl,-x -o $WORK/b001/exe/a.out -Qunused-arguments /private/tmp/nix-build-mimir-2.16.0.drv-0/go-link-3424585024/go.o /private/tmp/nix-build-mimir-2.16.0.drv-0/go-link-3424585024/000000.o /private/tmp/nix-build-mimir-2.16.0.drv-0/go-link-3424585024/000001.o /private/tmp/nix-build-mimir-2.16.0.drv-0/go-link-3424585024/000002.o /private/tmp/nix-build-mimir-2.16.0.drv-0/go-link-3424585024/000003.o /private/tmp/nix-build-mimir-2.16.0.drv-0/go-link-3424585024/000004.o /private/tmp/nix-build-mimir-2.16.0.drv-0/go-link-3424585024/000005.o /private/tmp/nix-build-mimir-2.16.0.drv-0/go-link-3424585024/000006.o /private/tmp/nix-build-mimir-2.16.0.drv-0/go-link-3424585024/000007.o /private/tmp/nix-build-mimir-2.16.0.drv-0/go-link-3424585024/000008.o /private/tmp/nix-build-mimir-2.16.0.drv-0/go-link-3424585024/000009.o /private/tmp/nix-build-mimir-2.16.0.drv-0/go-link-3424585024/000010.o /private/tmp/nix-build-mimir-2.16.0.drv-0/go-link-3424585024/000011.o /private/tmp/nix-build-mimir-2.16.0.drv-0/go-link-3424585024/000012.o -O2 -g -lresolv -O2 -g -framework CoreFoundation -framework CoreFoundation -framework Security -static
ld: library not found for -lcrt0.o
clang: error: linker command failed with exit code 1 (use -v to see invocation)
```

Not sure if something is missing from `buildInputs` or if this is some problem with the `-static` compiler flag.

### Additional context

None.

### System metadata

- system: `"aarch64-darwin"`
- host os: `Darwin 24.4.0, macOS 15.4`
- multi-user?: `yes`
- sandbox: `yes`
- version: `nix-env (Nix) 2.24.10`
- nixpkgs: `/nix/store/0d3h8gi2q46fb4l563h6pginjw2a90r4-source`

### Notify maintainers

@happysalada @bryanhonof @adamcstephens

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
GitHub: https://github.com/NixOS/nixpkgs/issues/398744
