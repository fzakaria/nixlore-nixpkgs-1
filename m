From: "CorbanR" <CorbanR@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Build failure: pikepdf
Date: Wed, 24 Apr 2024 23:03:31 +0000
Message-ID: <306651@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/306651
X-GitHub-Login: CorbanR
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Steps To Reproduce

Steps to reproduce the behavior:
1. Build pikepdf

### Build log
```
error: builder for '/nix/store/dzvr9f8mficrdm3wihrvb07zsdbfssi5-python3.9-pikepdf-8.13.0.drv' failed with exit code 1;
       last 10 log lines:
       > adding 'pikepdf-8.13.0.dist-info/top_level.txt'
       > adding 'pikepdf-8.13.0.dist-info/RECORD'
       > removing build/bdist.macosx-11.0-arm64/wheel
       > Successfully built pikepdf-8.13.0-cp39-cp39-macosx_11_0_arm64.whl
       > Finished creating a wheel...
       > Finished executing pypaBuildPhase
       > Running phase: pythonRuntimeDepsCheckHook
       > Executing pythonRuntimeDepsCheck
       > Checking runtime dependencies for pikepdf-8.13.0-cp39-cp39-macosx_11_0_arm64.whl
       >   - lxml<5,>=4.8 not satisfied by version 5.1.0
       For full logs, run 'nix log /nix/store/dzvr9f8mficrdm3wihrvb07zsdbfssi5-python3.9-pikepdf-8.13.0.drv'.
```
### Additional context

Looks like this maybe fixed by upgrading to latest pikepdf see https://github.com/pikepdf/pikepdf/blob/main/docs/releasenotes/version8.rst (Relaxed dependency requirements on lxml.......)

### Notify maintainers
@Kiwi @dotlambda
### Metadata

Please run `nix-shell -p nix-info --run "nix-info -m"` and paste the result.
```console
nix-shell -p nix-info --run "nix-info -m"
 - system: `"aarch64-darwin"`
 - host os: `Darwin 23.4.0, macOS 14.4.1`
 - multi-user?: `yes`
 - sandbox: `no`
 - version: `nix-env (Nix) 2.19.2`
 - channels(root): `"nixpkgs"`
 - nixpkgs: `/nix/store/7b7m3p9gc9da6cd7wgyabs3wg1832j0v-source`
```
---

Add a :+1: [reaction] to [issues you find important].

[reaction]: https://github.blog/2016-03-10-add-reactions-to-pull-requests-issues-and-comments/
[issues you find important]: https://github.com/NixOS/nixpkgs/issues?q=is%3Aissue+is%3Aopen+sort%3Areactions-%2B1-desc

---
GitHub: https://github.com/NixOS/nixpkgs/issues/306651
