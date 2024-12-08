From: "corbinwunderlich" <corbinwunderlich@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Build failure: xpraWithNvenc
Date: Sun, 08 Dec 2024 22:42:41 +0000
Message-ID: <363390@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/363390
X-GitHub-Login: corbinwunderlich
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## Steps To Reproduce

Steps to reproduce the behavior:

1. build xpraWithNvenc, using the latest unstable 6.2.1

## Build log

Build Log
error: builder for '/nix/store/057vb9qyfdlsrsng5624jinymp17ww9y-xpra-6.2.1.drv' failed with exit code 1;
       last 25 log lines:
       > * lib_xdamage          = 1.1.6
       > * lib_xext             = 1.3.6
       > * lib_xfixes           = 6.0.1
       > * lib_xkbfile          = 1.1.3
       > * lib_xrandr           = 1.5.4
       > * lib_xtst             = 1.2.5
       > * rebuilding XRGB_to_NV12: no file
       > * rebuilding XRGB_to_YUV444: no file
       > * rebuilding BGRX_to_NV12: no file
       > * rebuilding BGRX_to_YUV444: no file
       > * rebuilding BGRX_to_RGB: no file
       > * rebuilding RGBX_to_RGB: no file
       > * rebuilding RGBA_to_RGBAP: no file
       > * rebuilding BGRA_to_RGBAP: no file
       > Traceback (most recent call last):
       >   File "/build/source/nix_run_setup", line 8, in <module>
       >     exec(compile(getattr(tokenize, 'open', open)(__file__).read().replace('\\r\\n', '\\n'), __file__, 'exec'))
       >   File "setup.py", line 2560, in <module>
       >     r = subprocess.Popen(["./fs/bin/build_cuda_kernels.py"]+rebuild, env=env).wait()
       >         ^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^
       >   File "/nix/store/zv1kaq7f1q20x62kbjv6pfjygw5jmwl6-python3-3.12.7/lib/python3.12/subprocess.py", line 1026, in __init__
       >     self._execute_child(args, executable, preexec_fn, close_fds,
       >   File "/nix/store/zv1kaq7f1q20x62kbjv6pfjygw5jmwl6-python3-3.12.7/lib/python3.12/subprocess.py", line 1955, in _execute_child
       >     raise child_exception_type(errno_num, err_msg, err_filename)
       > FileNotFoundError: [Errno 2] No such file or directory: './fs/bin/build_cuda_kernels.py'
       For full logs, run 'nix log /nix/store/057vb9qyfdlsrsng5624jinymp17ww9y-xpra-6.2.1.drv'.
error: 1 dependencies of derivation '/nix/store/jdn786222n3777y0czx29xb7npdp2mrl-system-path.drv' failed to build
error (ignored): error: cannot unlink '"/tmp/nix-build-nvidia-vgpu-550.90.07-6.6.63.drv-2/build/NVIDIA-Linux-x86_64-550.90.07-grid"': Directory not empty
error: 1 dependencies of derivation '/nix/store/ld66jmkqq1qzbbj3dhnvqxvvwm9pxprf-unit-xpra.service.drv' failed to build
error: 1 dependencies of derivation '/nix/store/wx6rz51xq5v23s9li8c1p1lnc74ir5xs-nixos-system-nixvm-25.05.20241207.22c3f2c.drv' failed to build

## Additional context
I made my own package for xpra-html5, but it should not interfere with it in any way.

## Metadata

 - system: `"x86_64-linux"`
 - host os: `Linux 6.6.59, NixOS, 24.11 (Vicuna), 24.11.20241105.4aa3656`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.24.10`
 - channels(root): `"nixos-24.05, nixpkgs"`
 - nixpkgs: `/nix/store/sh0v21n9zc03b94qjj4jkkg5mbsjkpzr-source`

## Notify maintainers
@offlinehacker
@numinit
@mvnetbiz
@hxtmdev

---

Note for maintainers: Please tag this issue in your PR.

---

Add a :+1: [reaction] to [issues you find important].

[reaction]: https://github.blog/2016-03-10-add-reactions-to-pull-requests-issues-and-comments/
[issues you find important]: https://github.com/NixOS/nixpkgs/issues?q=is%3Aissue+is%3Aopen+sort%3Areactions-%2B1-desc

---
GitHub: https://github.com/NixOS/nixpkgs/issues/363390
