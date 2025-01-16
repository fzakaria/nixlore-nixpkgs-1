From: "re2bit" <re2bit@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: open-webui: fails to build on aarch64-darwin
Date: Thu, 16 Jan 2025 09:02:57 +0000
Message-ID: <374254@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/374254
X-GitHub-Login: re2bit
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Nixpkgs version

- Stable (24.11)

### Describe the bug

`nix-shell -p open-webui`

fails

`
Checking runtime dependencies for opentelemetry_proto-1.26.0-py3-none-any.whl
  - protobuf<5.0,>=3.19 not satisfied by version 5.28.2
error: builder for '/nix/store/7ljkx1bafb2515m45yywkzgn87q8gmih-python3.12-opentelemetry-proto-1.26.0.drv' failed with exit code 1;
       last 25 log lines:
       > Using pythonImportsCheckPhase
       > Sourcing python-namespaces-hook
       > Sourcing python-catch-conflicts-hook.sh
       > Sourcing pytest-check-hook
       > Using pytestCheckPhase
       > Running phase: unpackPhase
       > unpacking source archive /nix/store/sf1lvr2jk9l42l9z5v1hc2l05gsh8z32-source
       > source root is source/opentelemetry-proto
       > setting SOURCE_DATE_EPOCH to timestamp 315619200 of file source/opentelemetry-proto/tests/test_proto.py
       > Running phase: patchPhase
       > Running phase: updateAutotoolsGnuConfigScriptsPhase
       > Running phase: configurePhase
       > no configure script, doing nothing
       > Running phase: buildPhase
       > Executing pypaBuildPhase
       > Creating a wheel...
       > * Getting build dependencies for wheel...
       > * Building wheel...
       > Successfully built opentelemetry_proto-1.26.0-py3-none-any.whl
       > Finished creating a wheel...
       > Finished executing pypaBuildPhase
       > Running phase: pythonRuntimeDepsCheckHook
       > Executing pythonRuntimeDepsCheck
       > Checking runtime dependencies for opentelemetry_proto-1.26.0-py3-none-any.whl
       >   - protobuf<5.0,>=3.19 not satisfied by version 5.28.2
       For full logs, run 'nix log /nix/store/7ljkx1bafb2515m45yywkzgn87q8gmih-python3.12-opentelemetry-proto-1.26.0.drv'.
error: 1 dependencies of derivation '/nix/store/6mswgn88hai7vy32gdv44zkh94523s29-python3.12-opentelemetry-exporter-otlp-proto-grpc-1.26.0.drv' failed to build
error: 1 dependencies of derivation '/nix/store/mxm43ii39vflsbms2s4sb9qnmm45c62r-python3.12-chromadb-0.5.11.drv' failed to build
error: 1 dependencies of derivation '/nix/store/b1r1q2smqzvk8js4wnc9nlbgn9ni8393-open-webui-0.3.32.drv' failed to build`

### Steps to reproduce

execute `nix-shell -p open-webui`

### Expected behaviour

normal behaviour

### Screenshots

_No response_

### Relevant log output
```console

```
### Additional context

_No response_

### System metadata

- system: `"aarch64-darwin"`
 - host os: `Darwin 23.6.0, macOS 14.6.1`
 - multi-user?: `yes`
 - sandbox: `no`
 - version: `nix-env (Nix) 2.24.9`
 - channels(root): `"nixpkgs"`
 - nixpkgs: `/nix/store/0az17ihialzgdlg2r9jinzmh23dka8qz-source`

### Notify maintainers

---

**Note for maintainers:** Please tag this issue in your pull request description. (i.e. `Resolves #ISSUE`.)

### I assert that this issue is relevant for Nixpkgs

- [x] I assert that this is a bug and not a support request.
- [x] I assert that this is not a [duplicate of an existing issue](https://github.com/NixOS/nixpkgs/issues?q=is%3Aopen+is%3Aissue+label%3A%220.kind%3A+bug%22+-label%3A%226.topic%3A+darwin%22+-label%3A%226.topic%3A+nixos%22).
- [x] I assert that I have read the [NixOS Code of Conduct](https://github.com/NixOS/.github/blob/master/CODE_OF_CONDUCT.md) and agree to abide by it.

### Is this issue important to you?

Add a :+1: [reaction] to [issues you find important].

[reaction]: https://github.blog/2016-03-10-add-reactions-to-pull-requests-issues-and-comments/
[issues you find important]: https://github.com/NixOS/nixpkgs/issues?q=is%3Aissue+is%3Aopen+sort%3Areactions-%2B1-desc

---
GitHub: https://github.com/NixOS/nixpkgs/issues/374254
