From: "GaetanLepage" <GaetanLepage@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python3Packages.compressai: disable tests that hang pytest on Darwin
Date: Sun, 06 Jul 2025 11:18:04 +0000
Message-ID: <422812.c3041333188@nixpkgs.nixlore.dev>
In-Reply-To: <422812@nixpkgs.nixlore.dev>
References: <422812@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/422812#issuecomment-3041333188
X-GitHub-Login: GaetanLepage
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## `nixpkgs-review` result

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha)

Command: `nixpkgs-review pr 422812`

Logs: https://github.com/GaetanLepage/nixpkgs-review-gha/actions/runs/16098381206

---
### `x86_64-linux` (sandbox = true)

  :white_check_mark: 4 packages built:

- python312Packages.compressai
- python312Packages.compressai.dist
- python313Packages.compressai
- python313Packages.compressai.dist

---
### `aarch64-linux` (sandbox = true)

  :white_check_mark: 4 packages built:

- python312Packages.compressai
- python312Packages.compressai.dist
- python313Packages.compressai
- python313Packages.compressai.dist

---
### `x86_64-darwin` (sandbox = true)

  :x: 2 packages failed to build:

- python312Packages.compressai
- python312Packages.compressai.dist

  :white_check_mark: 2 packages built:

- python313Packages.compressai
- python313Packages.compressai.dist

---

Error logs: `x86_64-darwin`

python312Packages.compressai
<pre>    rc = osapipe.close()
_ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _

self = <os._wrap_close object at 0x1423da600>

>   ???
E   BrokenPipeError: [Errno 32] Broken pipe

<frozen os>:1040: BrokenPipeError
----------------------------- Captured stderr call -----------------------------
/nix/store/bzk59iv9qh7p5zi6r3j4cdgws61ggwij-bash-5.2p37/bin/sh: line 1: osascript: command not found
=============================== warnings summary ===============================
../../../../nix/store/8f6p15bbb88dma2wdbjcjc6nsg7zkl5y-python3.12-compressai-1.2.6/lib/python3.12/site-packages/compressai/models/video/google.py:353
  /nix/store/8f6p15bbb88dma2wdbjcjc6nsg7zkl5y-python3.12-compressai-1.2.6/lib/python3.12/site-packages/compressai/models/video/google.py:353: FutureWarning: `torch.cuda.amp.autocast(args...)` is deprecated. Please use `torch.amp.autocast('cuda', args...)` instead.
    @amp.autocast(enabled=False)

-- Docs: https://docs.pytest.org/en/stable/how-to/capture-warnings.html
=========================== short test summary info ============================
FAILED tests/test_plot.py::test_plot[plotly-ms-ssim-rgb] - BrokenPipeError: [Errno 32] Broken pipe
= 1 failed, 137 passed, 4 skipped, 45 deselected, 1 warning in 60.81s (0:01:00) =</pre>

---
### `aarch64-darwin` (sandbox = true)

  :x: 2 packages failed to build:

- python313Packages.compressai
- python313Packages.compressai.dist

  :white_check_mark: 2 packages built:

- python312Packages.compressai
- python312Packages.compressai.dist

---

Error logs: `aarch64-darwin`

python313Packages.compressai
<pre>
self = <os._wrap_close object at 0x13f97d1d0>

>   ???
E   BrokenPipeError: [Errno 32] Broken pipe

<frozen os>:1042: BrokenPipeError
----------------------------- Captured stderr call -----------------------------
/nix/store/nravshvfviv75plf26nwfwzg8ldl3z8s-bash-5.2p37/bin/sh: line 1: osascript: command not found
/nix/store/nravshvfviv75plf26nwfwzg8ldl3z8s-bash-5.2p37/bin/sh: line 1: osascript: command not found
=============================== warnings summary ===============================
../../../../nix/store/grsgvnnqkiysi3hn9rjj2inlpwjfxiac-python3.13-compressai-1.2.6/lib/python3.13/site-packages/compressai/models/video/google.py:353
  /nix/store/grsgvnnqkiysi3hn9rjj2inlpwjfxiac-python3.13-compressai-1.2.6/lib/python3.13/site-packages/compressai/models/video/google.py:353: FutureWarning: `torch.cuda.amp.autocast(args...)` is deprecated. Please use `torch.amp.autocast('cuda', args...)` instead.
    @amp.autocast(enabled=False)

-- Docs: https://docs.pytest.org/en/stable/how-to/capture-warnings.html
=========================== short test summary info ============================
FAILED tests/test_plot.py::test_plot[plotly-psnr] - BrokenPipeError: [Errno 32] Broken pipe
FAILED tests/test_plot.py::test_plot[plotly-psnr-rgb] - BrokenPipeError: [Errno 32] Broken pipe
===== 2 failed, 136 passed, 4 skipped, 45 deselected, 1 warning in 15.49s ======</pre>
