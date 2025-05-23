From: "dsaul" <dsaul@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: tts: unable to specify torch with cuda
Date: Fri, 23 May 2025 00:40:09 +0000
Message-ID: <409971@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/409971
X-GitHub-Login: dsaul
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Nixpkgs version

- Unstable (25.05)

### Describe the bug

In 24.11 we could use the --use_cuda flag to gpu accelerate coqui-tts, however in 25.05 this now errors with `AssertionError: Torch not compiled with CUDA enabled` .

There does exist a torchWithCuda python package, but there is no way to specify this for `tts`.

### Steps to reproduce

`environment.systemPackages = with pkgs; [
			tts
		];`

cmd:
`cat input.txt | xargs -0 tts --model_name "tts_models/multilingual/multi-dataset/xtts_v2" --speaker_wav mk3.wav --out_path "out.wav" --language_idx en --use_cuda --text`

Replace mk3.wav with a recording of a voice.

### Expected behaviour

No assertion error.

### Screenshots

_No response_

### Relevant log output
```console
025-05-22 19:34:26.899638: I tensorflow/core/platform/cpu_feature_guard.cc:210] This TensorFlow binary is optimized to use available CPU instructions in performance-critical operations.
To enable the following instructions: AVX2 FMA, in other operations, rebuild TensorFlow with the appropriate compiler flags.
AttributeError: 'MessageFactory' object has no attribute 'GetPrototype'
tts_models/multilingual/multi-dataset/xtts_v2 is already downloaded.
Using model: xtts
Traceback (most recent call last):
  File "/nix/store/8b0wpznqx2qhgc6xcvyxk4syp8i44lry-coqui-tts-0.26.0/bin/.tts-wrapped", line 9, in <module>
    sys.exit(main())
             ^^^^^^
  File "/nix/store/8b0wpznqx2qhgc6xcvyxk4syp8i44lry-coqui-tts-0.26.0/lib/python3.12/site-packages/TTS/bin/synthesize.py", line 375, in main
    ).to(device)
      ^^^^^^^^^^
  File "/nix/store/nxmbns8b85pl1lz86zmcdibyhczkygsw-python3.12-torch-2.6.0/lib/python3.12/site-packages/torch/nn/modules/module.py", line 1343, in to
    return self._apply(convert)
           ^^^^^^^^^^^^^^^^^^^^
  File "/nix/store/nxmbns8b85pl1lz86zmcdibyhczkygsw-python3.12-torch-2.6.0/lib/python3.12/site-packages/torch/nn/modules/module.py", line 903, in _apply
    module._apply(fn)
  File "/nix/store/nxmbns8b85pl1lz86zmcdibyhczkygsw-python3.12-torch-2.6.0/lib/python3.12/site-packages/torch/nn/modules/module.py", line 903, in _apply
    module._apply(fn)
  File "/nix/store/nxmbns8b85pl1lz86zmcdibyhczkygsw-python3.12-torch-2.6.0/lib/python3.12/site-packages/torch/nn/modules/module.py", line 903, in _apply
    module._apply(fn)
  [Previous line repeated 2 more times]
  File "/nix/store/nxmbns8b85pl1lz86zmcdibyhczkygsw-python3.12-torch-2.6.0/lib/python3.12/site-packages/torch/nn/modules/module.py", line 930, in _apply
    param_applied = fn(param)
                    ^^^^^^^^^
  File "/nix/store/nxmbns8b85pl1lz86zmcdibyhczkygsw-python3.12-torch-2.6.0/lib/python3.12/site-packages/torch/nn/modules/module.py", line 1329, in convert
    return t.to(
           ^^^^^
  File "/nix/store/nxmbns8b85pl1lz86zmcdibyhczkygsw-python3.12-torch-2.6.0/lib/python3.12/site-packages/torch/cuda/__init__.py", line 310, in _lazy_init
    raise AssertionError("Torch not compiled with CUDA enabled")
AssertionError: Torch not compiled with CUDA enabled
```
### Additional context

_No response_

### System metadata

 - system: `"x86_64-linux"`
 - host os: `Linux 6.12.28, NixOS, 25.05 (Warbler), 25.05beta801537.2e1496bf8652`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.28.3`
 - channels(root): `"agenix, home-manager-25.05.tar.gz, nixos-25.05, nixos-unstable"`
 - nixpkgs: `/nix/store/vvpi1cqrksxm6d4kpwmlnfw17r3sxxc1-nixos-25.05/nixos`

### Notify maintainers

@Mic92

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
GitHub: https://github.com/NixOS/nixpkgs/issues/409971
