From: "ghost" <ghost@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Build failure: herbstluftwm
Date: Wed, 17 Jul 2024 07:06:58 +0000
Message-ID: <327840@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/327840
X-GitHub-Login: ghost
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Steps To Reproduce

Steps to reproduce the behavior:
1. `nix-shell -p herbstluftwm`

### Build log

```
----------------------------- Captured stdout call -----------------------------
Running: Xephyr -nolisten tcp -screen 500x450x24 -screen 300x400x24 -extension XINERAMA +extension RANDR -displayfd 19
=========================== short test summary info ============================
FAILED ../tests/test_monitor_detection.py::test_detect_monitors_xinerama[Xephyr-screens0] - FileNotFoundError: [Errno 2] No such file or directory: 'Xephyr'
FAILED ../tests/test_monitor_detection.py::test_detect_monitors_xinerama[Xephyr-screens1] - FileNotFoundError: [Errno 2] No such file or directory: 'Xephyr'
FAILED ../tests/test_monitor_detection.py::test_detect_monitors_xrandr[screens0] - FileNotFoundError: [Errno 2] No such file or directory: 'Xephyr'
========== 3 failed, 2144 passed, 205 deselected in 233.29s (0:03:53) ==========
/nix/store/5r0df66ikad3xw06azlqvswcvncll8wa-stdenv-linux/setup: line 1641: pop_var_context: head of shell_variables not a function context
error: builder for '/nix/store/27mjvw55x0s6nj6b86yqc6cryc47pnv7-herbstluftwm-0.9.5.drv' failed with exit code 1;
       last 10 log lines:
       > _FontTransOpen: Unable to Parse address ${prefix}/share/fonts/X11/100dpi/
       > _FontTransOpen: Unable to Parse address ${prefix}/share/fonts/X11/75dpi/
       > ----------------------------- Captured stdout call -----------------------------
       > Running: Xephyr -nolisten tcp -screen 500x450x24 -screen 300x400x24 -extension XINERAMA +extension RANDR -displayfd 19
       > =========================== short test summary info ============================
       > FAILED ../tests/test_monitor_detection.py::test_detect_monitors_xinerama[Xephyr-screens0] - FileNotFoundError: [Errno 2] No such file or directory: 'Xephyr'
       > FAILED ../tests/test_monitor_detection.py::test_detect_monitors_xinerama[Xephyr-screens1] - FileNotFoundError: [Errno 2] No such file or directory: 'Xephyr'
       > FAILED ../tests/test_monitor_detection.py::test_detect_monitors_xrandr[screens0] - FileNotFoundError: [Errno 2] No such file or directory: 'Xephyr'
       > ========== 3 failed, 2144 passed, 205 deselected in 233.29s (0:03:53) ==========
       > /nix/store/5r0df66ikad3xw06azlqvswcvncll8wa-stdenv-linux/setup: line 1641: pop_var_context: head of shell_variables not a function context
```

### Additional context

Dependencies are missing for running test `test_monitor_detection`
Likely caused by this commit 3 weeks ago.
https://github.com/NixOS/nixpkgs/commit/42c4ffb9192a93a78a518a4daef0c4a406377fd0

### Notify maintainers

@K900 

### Metadata

Please run `nix-shell -p nix-info --run "nix-info -m"` and paste the result.

```console
[user@system:~]$ nix-shell -p nix-info --run "nix-info -m"
 - system: `"x86_64-linux"`
 - host os: `Linux 6.8.12, NixOS, 24.11 (Vicuna), 24.11.20240716.9355fa8`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.18.5`
 - channels(root): `"nixos"`
 - nixpkgs: `/nix/store/77ijmdbv96rhqj2sr7aq0i5q8p16ii0d-source`
```

---

Add a :+1: [reaction] to [issues you find important].

[reaction]: https://github.blog/2016-03-10-add-reactions-to-pull-requests-issues-and-comments/
[issues you find important]: https://github.com/NixOS/nixpkgs/issues?q=is%3Aissue+is%3Aopen+sort%3Areactions-%2B1-desc

---
GitHub: https://github.com/NixOS/nixpkgs/issues/327840
