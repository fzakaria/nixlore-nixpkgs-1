From: "vikanezrimaya" <vikanezrimaya@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: whisper-cpp: segfault on initializing (any?) backend due to no backends being present
Date: Thu, 22 May 2025 09:15:02 +0000
Message-ID: <409684@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/409684
X-GitHub-Login: vikanezrimaya
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Nixpkgs version

- Unstable (25.05)

### Describe the bug

`whisper-cpp`'s executables segfault (null pointer dereference) right after loading a model:
```
#0  ggml_backend_dev_backend_reg (device=0x0) at /build/source/ggml/src/ggml-backend.cpp:472
#1  0x00007ffff7f6d34f in make_buft_list (params=...) at /build/source/src/whisper.cpp:1410
#2  0x00007ffff7f7622b in whisper_model_load (loader=loader@entry=0x7fffffffb740, wctx=...) at /build/source/src/whisper.cpp:1725
#3  0x00007ffff7f77690 in whisper_init_with_params_no_state (loader=loader@entry=0x7fffffffb740, params=...) at /build/source/src/whisper.cpp:3734
#4  0x00007ffff7f777e6 in whisper_init_from_file_with_params_no_state (path_model=0x4c3d00 "/home/vika/ggml-base.en.bin", params=...) at /build/source/src/whisper.cpp:3670
#5  0x00007ffff7f78663 in whisper_init_from_file_with_params (path_model=<optimized out>, params=...) at /build/source/src/whisper.cpp:3747
#6  0x000000000042207d in main (argc=4, argv=0x7fffffffc3f8) at /nix/store/9ds850ifd4jwcccpp3v14818kk74ldf2-gcc-14.2.1.20250322/include/c++/14.2.1.20250322/bits/basic_string.h:227
```
### Steps to reproduce

1. Download a Whisper model. Any model will do.
2. `nix shell nixpkgs#whisper-cpp -c whisper-stream -m ggml-base.en.bin`
3. Observe the crash

### Expected behaviour

whisper-cpp works

### Screenshots

_No response_

### Relevant log output
```console
whisper_init_from_file_with_params_no_state: loading model from '/home/vika/ggml-base.en.bin'
whisper_init_with_params_no_state: use gpu    = 1
whisper_init_with_params_no_state: flash attn = 0
whisper_init_with_params_no_state: gpu_device = 0
whisper_init_with_params_no_state: dtw        = 0
whisper_init_with_params_no_state: devices    = 0
whisper_init_with_params_no_state: backends   = 0
whisper_model_load: loading model
whisper_model_load: n_vocab       = 51864
whisper_model_load: n_audio_ctx   = 1500
whisper_model_load: n_audio_state = 512
whisper_model_load: n_audio_head  = 8
whisper_model_load: n_audio_layer = 6
whisper_model_load: n_text_ctx    = 448
whisper_model_load: n_text_state  = 512
whisper_model_load: n_text_head   = 8
whisper_model_load: n_text_layer  = 6
whisper_model_load: n_mels        = 80
whisper_model_load: ftype         = 1
whisper_model_load: qntvr         = 0
whisper_model_load: type          = 2 (base)
whisper_model_load: adding 1607 extra tokens
whisper_model_load: n_langs       = 99
Segmentation fault (core dumped)
```
### Additional context

Note how it says 0 backends and 0 devices in the logs. Building without any CMake options allows usage of the CPU backend.

The ROCm build also seems affected, weirdly.

### System metadata

Nixpkgs version I'm using at the time of writing: equivalent to 2795c506fe8fb7b03c36ccb51f75b6df0ab2553f

### Notify maintainers

cc @dit7ya @hughobrien @aviallon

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
GitHub: https://github.com/NixOS/nixpkgs/issues/409684
