From: "hoh" <hoh@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] python3Packages.thinc: 9.1.1 -> 8.3.6, revert fixes python3Packages.spacy
Date: Thu, 08 May 2025 10:29:16 +0000
Message-ID: <404881.c2862556158@nixpkgs.nixlore.dev>
In-Reply-To: <404881@nixpkgs.nixlore.dev>
References: <404881@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/404881#issuecomment-2862556158
X-GitHub-Login: hoh
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The `llama-index` package indeed does not build, nor its dependencies, but that seems to be unrelated as I get the following error:
```
error: builder for '/nix/store/s66y7kp1bng0n38pbfa72qpdzc04nyrr-python3.12-llama-parse-0.6.4.post1.drv' failed with exit code 1;
...
       > Checking runtime dependencies for llama_parse-0.6.4.post1-py3-none-any.whl
       >   - llama-cloud-services not installed
```
Full log:
```
git log -2
commit 4d70a36762d89ab609ad6fbf9aab0fffa16023de (HEAD -> hoh-fix-spacy)
Author: Hugo Herter <git@hugoherter.com>
Date:   Wed May 7 12:53:01 2025 +0200

    python3Packages.spacy: unmark as broken
    
    Since the breakage is fixed by reverting
    python3Packages.thinc: 9.1.1 -> 8.3.6

commit afe8a730f785dc871510061bc9f2296146dcac83
Author: Hugo Herter <git@hugoherter.com>
Date:   Wed May 7 12:05:26 2025 +0200

    python3Packages.thinc: 9.1.1 -> 8.3.6
    
    Package python3Packages.spacy depends on
    `thinc<8.4.0`, but python3Packages.thinc refers to
     version 9.1.1 and this breaks the `spacy` package.
    
    Some dependency issues were fixed since the last
    8.x.x release of thinc in nixpkgs, making this
    a simple version switch.
    
    The package python3Packages.spacy appears to be
    the only dependent on python3Packages.thinc:
    
    ```shell
    grep -rl 'thinc' pkgs/
    pkgs/applications/editors/vim/plugins/generated.nix
    pkgs/applications/editors/vim/plugins/vim-plugin-names
    pkgs/development/python-modules/spacy/default.nix
    pkgs/development/python-modules/thinc/default.nix
    pkgs/top-level/python-packages.nix
    ```
    
    Related to:
    https://github.com/NixOS/nixpkgs/issues/402089
```
```
nix-build -A python312Packages.spacy .
/nix/store/sm1v7cga2y9qpm67ivi4q8ycmfj8r7pg-python3.12-spacy-3.8.5
```
```
nix-build -A python312Packages.llama-index .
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
Sourcing python-remove-tests-dir-hook
Sourcing python-catch-conflicts-hook.sh
Sourcing python-remove-bin-bytecode-hook.sh
Sourcing pypa-build-hook
Using pypaBuildPhase
Sourcing python-runtime-deps-check-hook
Using pythonRuntimeDepsCheckHook
unpacking source archive /nix/store/2z1dms5nplw7d31yjahkvdq2sk0sp9nj-llama_index_program_openai-0.3.1.tar.gz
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
Running phase: configurePhase
Running phase: updateAutotoolsGnuConfigScriptsPhase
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
Il will investigate that issue, but it appears likely unrelated to `thinc` and `spacy`.
