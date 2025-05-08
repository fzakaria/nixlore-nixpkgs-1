From: "hoh" <hoh@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: python3Packages.llama-index: fails to build on master
Date: Thu, 08 May 2025 12:56:32 +0000
Message-ID: <405231@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/405231
X-GitHub-Login: hoh
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Nixpkgs version

- Unstable (25.05)

### Describe the bug

The package `python312Packages.llama-index` fails to build on the `master` branch due to missing dependency `llama-cloud-services`.



### Steps to reproduce

Build the package from `nixpkgs` branch `master`.

```
git clone https://github.com/NixOS/nixpkgs.git
cd ./nixpkgs
git checkout master
nix-build -A python312Packages.llama-index .
```

### Expected behaviour

No build error

### Screenshots

_No response_

### Relevant log output

```console
these 6 derivations will be built:
  /nix/store/5s4l74sgkyricx97bbxcib72vc4c0p06-python3.12-llama-index-program-openai-0.3.1.drv
  /nix/store/g5rl81gclfv8sc7c9ji6z62md2hnzwy5-python3.12-llama-index-cli-0.4.1.drv
  /nix/store/s66y7kp1bng0n38pbfa72qpdzc04nyrr-python3.12-llama-parse-0.6.4.post1.drv
  /nix/store/m2axszwkgdc88jskix05rgxsvf61rx1n-python3.12-llama-index-readers-llama-parse-0.4.0.drv
  /nix/store/yamn01g5j3vnz16aiajdj8j0y3i65rdn-python3.12-llama-index-question-gen-openai-0.3.0.drv
  /nix/store/v4sq4vvcw5zfj3gqqsz2gk3q4nmj4m2a-python3.12-llama-index-0.12.23.drv
building '/nix/store/g5rl81gclfv8sc7c9ji6z62md2hnzwy5-python3.12-llama-index-cli-0.4.1.drv'...
building '/nix/store/5s4l74sgkyricx97bbxcib72vc4c0p06-python3.12-llama-index-program-openai-0.3.1.drv'...
building '/nix/store/s66y7kp1bng0n38pbfa72qpdzc04nyrr-python3.12-llama-parse-0.6.4.post1.drv'...
Sourcing python-remove-tests-dir-hook
Sourcing python-catch-conflicts-hook.sh
Sourcing python-remove-bin-bytecode-hook.sh
Sourcing pypa-build-hook
Using pypaBuildPhase
Sourcing python-runtime-deps-check-hook
Using pythonRuntimeDepsCheckHook
Sourcing pypa-install-hook
Using pypaInstallPhase
Sourcing python-imports-check-hook.sh
Using pythonImportsCheckPhase
Sourcing python-namespaces-hook
Sourcing python-catch-conflicts-hook.sh
Sourcing python-remove-tests-dir-hook
Sourcing python-catch-conflicts-hook.sh
Sourcing python-remove-bin-bytecode-hook.sh
Sourcing pypa-build-hook
Using pypaBuildPhase
Sourcing python-runtime-deps-check-hook
Using pythonRuntimeDepsCheckHook
Sourcing pypa-install-hook
Using pypaInstallPhase
Sourcing python-imports-check-hook.sh
Using pythonImportsCheckPhase
Sourcing python-namespaces-hook
Sourcing python-catch-conflicts-hook.sh
Running phase: unpackPhase
unpacking source archive /nix/store/vijsxvgp367l9sskh0gcjam7988dn1qc-llama_index_cli-0.4.1.tar.gz
source root is llama_index_cli-0.4.1
Running phase: unpackPhase
unpacking source archive /nix/store/2z1dms5nplw7d31yjahkvdq2sk0sp9nj-llama_index_program_openai-0.3.1.tar.gz
Sourcing python-remove-tests-dir-hook
Sourcing python-catch-conflicts-hook.sh
Sourcing python-remove-bin-bytecode-hook.sh
Sourcing pypa-build-hook
Using pypaBuildPhase
Sourcing python-runtime-deps-check-hook
Using pythonRuntimeDepsCheckHook
setting SOURCE_DATE_EPOCH to timestamp 1740690787 of file "llama_index_cli-0.4.1/pyproject.toml"
Sourcing pypa-install-hook
Using pypaInstallPhase
Sourcing python-imports-check-hook.sh
Using pythonImportsCheckPhase
Sourcing python-namespaces-hook
Sourcing python-catch-conflicts-hook.sh
source root is llama_index_program_openai-0.3.1
Running phase: patchPhase
setting SOURCE_DATE_EPOCH to timestamp 1732559925 of file "llama_index_program_openai-0.3.1/pyproject.toml"
Running phase: updateAutotoolsGnuConfigScriptsPhase
Running phase: patchPhase
Running phase: updateAutotoolsGnuConfigScriptsPhase
Running phase: configurePhase
Running phase: configurePhase
no configure script, doing nothing
Running phase: buildPhase
Executing pypaBuildPhase
Creating a wheel...
pypa build flags: --no-isolation --outdir dist/ --wheel
no configure script, doing nothing
Running phase: buildPhase
Executing pypaBuildPhase
Creating a wheel...
pypa build flags: --no-isolation --outdir dist/ --wheel
Running phase: unpackPhase
unpacking source archive /nix/store/vsipqj7f95bvsm2p6kbdpwj235sz4j9w-llama_parse-0.6.4.post1.tar.gz
source root is llama_parse-0.6.4.post1
setting SOURCE_DATE_EPOCH to timestamp 1741277639 of file "llama_parse-0.6.4.post1/pyproject.toml"
Running phase: patchPhase
Running phase: updateAutotoolsGnuConfigScriptsPhase
Running phase: configurePhase
no configure script, doing nothing
Running phase: buildPhase
Executing pypaBuildPhase
Creating a wheel...
pypa build flags: --no-isolation --outdir dist/ --wheel
* Getting build dependencies for wheel...
* Getting build dependencies for wheel...
* Getting build dependencies for wheel...
* Building wheel...
* Building wheel...
* Building wheel...
Successfully built llama_index_program_openai-0.3.1-py3-none-any.whl
Finished creating a wheel...
/build/llama_index_program_openai-0.3.1/dist /build/llama_index_program_openai-0.3.1
Successfully built llama_index_cli-0.4.1-py3-none-any.whl
Finished creating a wheel...
Finished executing pypaBuildPhase
Running phase: pythonRuntimeDepsCheckHook
Executing pythonRuntimeDepsCheck
Checking runtime dependencies for llama_index_cli-0.4.1-py3-none-any.whl
Unpacking to: unpacked/llama_index_program_openai-0.3.1...OK
Successfully built llama_parse-0.6.4.post1-py3-none-any.whl
Finished creating a wheel...
Finished executing pypaBuildPhase
Running phase: pythonRuntimeDepsCheckHook
Executing pythonRuntimeDepsCheck
Checking runtime dependencies for llama_parse-0.6.4.post1-py3-none-any.whl
Repacking wheel as ./llama_index_program_openai-0.3.1-py3-none-any.whl...OK
/build/llama_index_program_openai-0.3.1
Finished executing pypaBuildPhase
Running phase: pythonRuntimeDepsCheckHook
Executing pythonRuntimeDepsCheck
Checking runtime dependencies for llama_index_program_openai-0.3.1-py3-none-any.whl
  - llama-cloud-services not installed
Finished executing pythonRuntimeDepsCheck
Running phase: installPhase
Executing pypaInstallPhase
error: builder for '/nix/store/s66y7kp1bng0n38pbfa72qpdzc04nyrr-python3.12-llama-parse-0.6.4.post1.drv' failed with exit code 1;
       last 25 log lines:
       > Sourcing python-imports-check-hook.sh
       > Using pythonImportsCheckPhase
       > Sourcing python-namespaces-hook
       > Sourcing python-catch-conflicts-hook.sh
       > Running phase: unpackPhase
       > unpacking source archive /nix/store/vsipqj7f95bvsm2p6kbdpwj235sz4j9w-llama_parse-0.6.4.post1.tar.gz
       > source root is llama_parse-0.6.4.post1
       > setting SOURCE_DATE_EPOCH to timestamp 1741277639 of file "llama_parse-0.6.4.post1/pyproject.toml"
       > Running phase: patchPhase
       > Running phase: updateAutotoolsGnuConfigScriptsPhase
       > Running phase: configurePhase
       > no configure script, doing nothing
       > Running phase: buildPhase
       > Executing pypaBuildPhase
       > Creating a wheel...
       > pypa build flags: --no-isolation --outdir dist/ --wheel
       > * Getting build dependencies for wheel...
       > * Building wheel...
       > Successfully built llama_parse-0.6.4.post1-py3-none-any.whl
       > Finished creating a wheel...
       > Finished executing pypaBuildPhase
       > Running phase: pythonRuntimeDepsCheckHook
       > Executing pythonRuntimeDepsCheck
       > Checking runtime dependencies for llama_parse-0.6.4.post1-py3-none-any.whl
       >   - llama-cloud-services not installed
       For full logs, run 'nix-store -l /nix/store/s66y7kp1bng0n38pbfa72qpdzc04nyrr-python3.12-llama-parse-0.6.4.post1.drv'.
error: 1 dependencies of derivation '/nix/store/m2axszwkgdc88jskix05rgxsvf61rx1n-python3.12-llama-index-readers-llama-parse-0.4.0.drv' failed to build
error: 1 dependencies of derivation '/nix/store/v4sq4vvcw5zfj3gqqsz2gk3q4nmj4m2a-python3.12-llama-index-0.12.23.drv' failed to build
```

### Additional context

I wanted to use `llama-index` from `master` but faced an issue with the previously broken `python312Packages.spacy` dependency. The later has been fixed in https://github.com/NixOS/nixpkgs/pull/404881 , revealing this issue.

### System metadata

 - system: `"x86_64-linux"`
 - host os: `Linux 6.14.5, NixOS, 24.11 (Vicuna), 24.11.717703.5b35d248e920`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.24.14`
 - channels(root): `"home-manager-24.11.tar.gz, nixos-24.11, nixos-hardware, nixos-unstable"`
 - nixpkgs: `/nix/var/nix/profiles/per-user/root/channels/nixos`

### Notify maintainers

@fabaff 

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
GitHub: https://github.com/NixOS/nixpkgs/issues/405231
