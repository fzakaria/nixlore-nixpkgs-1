From: "chrisportela" <chrisportela@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: vllm: cannot serve models using CUDA + NVIDIA 5090
Date: Thu, 19 Jun 2025 19:15:24 +0000
Message-ID: <406675.c2988956297@nixpkgs.nixlore.dev>
In-Reply-To: <406675@nixpkgs.nixlore.dev>
References: <406675@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/406675#issuecomment-2988956297
X-GitHub-Login: chrisportela
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Investigated more and looks like there is some kind of timeout when checking `python312.einops`. I disabled checks for it, but now I am getting a strange error in the buildPhase of `vllm`: "ERROR Missing dependencies: setuptools<80.0.0,>=77.0.3"

**Build Output**
```
❯ nix-build --arg config '{ allowUnfree = true; cudaSupport = true; cudaCapabilities = [ "8.6" ]; cudaForwardCompat = false; }' -A python312Packages.vllm --cores 4 .
this derivation will be built:
  /nix/store/96nxyxkybknday5w72n7x5inn5935ch0-python3.12-vllm-0.9.1.drv
building '/nix/store/96nxyxkybknday5w72n7x5inn5935ch0-python3.12-vllm-0.9.1.drv'...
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
Sourcing setup-cuda-hook
Sourcing auto-add-driver-runpath-hook
Using autoAddDriverRunpath
Sourcing fix-elf-files.sh
Running phase: unpackPhase
unpacking source archive /nix/store/52psy0lz3cg3xfzgzhls3pmkcl9r5jlj-source
source root is source
setting SOURCE_DATE_EPOCH to timestamp 315619200 of file "source/vllm/worker/xpu_worker.py"
Running phase: patchPhase
applying patch /nix/store/5qg48idk5q7ibqm49r94cxapp3di0n4x-remove-unused-opentelemetry-semantic-conventions-ai-dep.patch
patching file examples/online_serving/opentelemetry/README.md
patching file requirements/common.txt
applying patch /nix/store/dj28xg7xahczx9pk33m56dbmb1lhc44s-fall-back-to-gloo-when-nccl-unavailable.patch
patching file vllm/distributed/parallel_state.py
applying patch /nix/store/rgygdazkdpmg5kf5nxg3v6igra4l8wxf-0002-setup.py-nix-support-respect-cmakeFlags.patch
patching file setup.py
Hunk #1 succeeded at 19 with fuzz 2 (offset 4 lines).
Hunk #2 succeeded at 157 with fuzz 2 (offset -11 lines).
applying patch /nix/store/2rcbrlj5rhmx6kz64jj1kwpfqsi80idr-0003-propagate-pythonpath.patch
patching file vllm/model_executor/models/registry.py
Hunk #1 succeeded at 591 (offset 70 lines).
applying patch /nix/store/x24k237h6frqbp4l8fgsq3rcxvwa9i5v-0004-drop-lsmod.patch
patching file setup.py
Hunk #1 succeeded at 432 (offset 92 lines).
applying patch /nix/store/ck3pls0n4yv0pdjkc5wid9ca6xg48j6f-0005-drop-intel-reqs.patch
patching file requirements/cpu.txt
Running phase: updateAutotoolsGnuConfigScriptsPhase
Running phase: configurePhase
Executing setupCUDAToolkitCompilers
no configure script, doing nothing
Running phase: buildPhase
Executing pypaBuildPhase
Setting SETUPTOOLS_SCM_PRETEND_VERSION to 0.9.1
Including all tracked files automatically
Creating a wheel...
pypa build flags: --no-isolation --outdir dist/ --wheel
* Getting build dependencies for wheel...
No CUDA runtime is found, using CUDA_HOME='/nix/store/ag5m6zib9gkhwag77qv37c2ws1096d8n-cuda_nvcc-12.8.93'
running egg_info
creating vllm.egg-info
writing vllm.egg-info/PKG-INFO
writing dependency_links to vllm.egg-info/dependency_links.txt
writing entry points to vllm.egg-info/entry_points.txt
writing requirements to vllm.egg-info/requires.txt
writing top-level names to vllm.egg-info/top_level.txt
writing manifest file 'vllm.egg-info/SOURCES.txt'
reading manifest file 'vllm.egg-info/SOURCES.txt'
reading manifest template 'MANIFEST.in'
adding license file 'LICENSE'
writing manifest file 'vllm.egg-info/SOURCES.txt'

ERROR Missing dependencies:
        setuptools<80.0.0,>=77.0.3
error: builder for '/nix/store/96nxyxkybknday5w72n7x5inn5935ch0-python3.12-vllm-0.9.1.drv' failed with exit code 1;
       last 25 log lines:
       > Executing setupCUDAToolkitCompilers
       > no configure script, doing nothing
       > Running phase: buildPhase
       > Executing pypaBuildPhase
       > Setting SETUPTOOLS_SCM_PRETEND_VERSION to 0.9.1
       > Including all tracked files automatically
       > Creating a wheel...
       > pypa build flags: --no-isolation --outdir dist/ --wheel
       > * Getting build dependencies for wheel...
       > No CUDA runtime is found, using CUDA_HOME='/nix/store/ag5m6zib9gkhwag77qv37c2ws1096d8n-cuda_nvcc-12.8.93'
       > running egg_info
       > creating vllm.egg-info
       > writing vllm.egg-info/PKG-INFO
       > writing dependency_links to vllm.egg-info/dependency_links.txt
       > writing entry points to vllm.egg-info/entry_points.txt
       > writing requirements to vllm.egg-info/requires.txt
       > writing top-level names to vllm.egg-info/top_level.txt
       > writing manifest file 'vllm.egg-info/SOURCES.txt'
       > reading manifest file 'vllm.egg-info/SOURCES.txt'
       > reading manifest template 'MANIFEST.in'
       > adding license file 'LICENSE'
       > writing manifest file 'vllm.egg-info/SOURCES.txt'
       >
       > ERROR Missing dependencies:
       >         setuptools<80.0.0,>=77.0.3
       For full logs, run:
         nix log /nix/store/96nxyxkybknday5w72n7x5inn5935ch0-python3.12-vllm-0.9.1.drv
```
I have already checked that setuptools should be `v78.1.0` and included it explicitly in the `buildInputs` and `dependencies`. It's already specified in `build-system`. Failures are immediate.

**Also:** I can only get it to build right now with CUDA "8.6", using "12.0" causes it to fail building some other dependency. So there is probably some problem with running it on 5090s still anyways. I am going to try some other things, but so far I think I am stuck.
