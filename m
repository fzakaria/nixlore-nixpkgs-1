From: "ooJaan" <ooJaan@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Build failure: vllm
Date: Wed, 04 Jun 2025 07:54:52 +0000
Message-ID: <413831@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/413831
X-GitHub-Login: ooJaan
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Nixpkgs version

- Stable (25.05)

### Steps to reproduce
```nix
environment.systemPackages = with pkgs; [
    (pkgs.vllm.override { 
        cudaSupport = true;
    })
];
```
### Can Hydra reproduce this build failure?

No, Hydra cannot reproduce this build failure.

### Link to Hydra build job

_No response_

### Relevant log output
```console
Running phase: configurePhase
Executing setupCUDAToolkitCompilers
no configure script, doing nothing
Running phase: buildPhase
Executing pypaBuildPhase
Setting SETUPTOOLS_SCM_PRETEND_VERSION to 0.8.3
Including all tracked files automatically
Creating a wheel...
pypa build flags: --no-isolation --outdir dist/ --wheel
* Getting build dependencies for wheel...
Traceback (most recent call last):
  File "/nix/store/0knxh6v0a78zlgnj1h0rni517cam4azm-python3.12-pyproject-hooks-1.2.0/lib/python3.12/site-packages/pyproject_hooks/_in_process/_in_process.py", line 389, in <module>
    main()
  File "/nix/store/0knxh6v0a78zlgnj1h0rni517cam4azm-python3.12-pyproject-hooks-1.2.0/lib/python3.12/site-packages/pyproject_hooks/_in_process/_in_process.py", line 373, in main
    json_out["return_val"] = hook(**hook_input["kwargs"])
                             ^^^^^^^^^^^^^^^^^^^^^^^^^^^^
  File "/nix/store/0knxh6v0a78zlgnj1h0rni517cam4azm-python3.12-pyproject-hooks-1.2.0/lib/python3.12/site-packages/pyproject_hooks/_in_process/_in_process.py", line 143, in get_requires_for_build_wheel
    return hook(config_settings)
           ^^^^^^^^^^^^^^^^^^^^^
  File "/nix/store/mzkzsbrp7vy4sx09ggqsa8i5v4gp50nc-python3.12-setuptools-78.1.0/lib/python3.12/site-packages/setuptools/build_meta.py", line 334, in get_requires_for_build_wheel
    return self._get_build_requires(config_settings, requirements=[])
           ^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^
  File "/nix/store/mzkzsbrp7vy4sx09ggqsa8i5v4gp50nc-python3.12-setuptools-78.1.0/lib/python3.12/site-packages/setuptools/build_meta.py", line 304, in _get_build_requires
    self.run_setup()
  File "/nix/store/mzkzsbrp7vy4sx09ggqsa8i5v4gp50nc-python3.12-setuptools-78.1.0/lib/python3.12/site-packages/setuptools/build_meta.py", line 320, in run_setup
    exec(code, locals())
  File "<string>", line 682, in <module>
  File "<string>", line 585, in get_vllm_version
RuntimeError: Unknown runtime environment

ERROR Backend subprocess exited when trying to invoke get_requires_for_build_wheel
error: builder for '/nix/store/9y8dfy20rq2dzmwg5iqzg2mgm6azygw7-python3.12-vllm-0.8.3.drv' failed with exit code 1
error: 1 dependencies of derivation '/nix/store/wnx8yz3df132z6qzvpl85igf6s7p7n3x-system-path.drv' failed to build
error: 1 dependencies of derivation '/nix/store/vhhp5d6fymz5bly5flxk8hkw6ckz7wim-nixos-system-nixos-llm-25.05.802985.a59eb7800787.drv' failed to build
```
### Additional context

Nvidia drivers seem to be installed correctly and work with ollama:
```console
+-----------------------------------------------------------------------------------------+
| NVIDIA-SMI 570.144                Driver Version: 570.144        CUDA Version: 12.8     |
|-----------------------------------------+------------------------+----------------------+
| GPU  Name                 Persistence-M | Bus-Id          Disp.A | Volatile Uncorr. ECC |
| Fan  Temp   Perf          Pwr:Usage/Cap |           Memory-Usage | GPU-Util  Compute M. |
|                                         |                        |               MIG M. |
|=========================================+========================+======================|
|   0  NVIDIA GeForce RTX 3090        Off |   00000000:00:10.0 Off |                  N/A |
| 33%   25C    P8              8W /  350W |       4MiB /  24576MiB |      0%      Default |
|                                         |                        |                  N/A |
+-----------------------------------------+------------------------+----------------------+
                                                                                         
+-----------------------------------------------------------------------------------------+
| Processes:                                                                              |
|  GPU   GI   CI              PID   Type   Process name                        GPU Memory |
|        ID   ID                                                               Usage      |
|=========================================================================================|
|  No running processes found                                                             |
+-----------------------------------------------------------------------------------------+
```
### System metadata

 - system: `"x86_64-linux"`
 - host os: `Linux 6.12.31, NixOS, 25.05 (Warbler), 25.05.802985.a59eb7800787`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.28.3`
 - nixpkgs: `/nix/store/5psbqk713yzsw3rd58x1vwvdh4q4k7lg-nixos-25.05.802985.a59eb7800787/nixos`

### Notify maintainers

@happysalada  @CertainLach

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
GitHub: https://github.com/NixOS/nixpkgs/issues/413831
