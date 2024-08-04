From: "LeFlorians" <LeFlorians@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Build failure: skia-aseprite (aarch64-darwin)
Date: Sun, 04 Aug 2024 18:46:45 +0000
Message-ID: <332312@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/332312
X-GitHub-Login: LeFlorians
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Steps To Reproduce

Steps to reproduce the behavior:

Build the package with
```
nix build nixpkgs#skia-aseprite
```
(Most certainly a platform-specific build failure)

### Build log
```
error: builder for '/nix/store/srml7zl7xq763758r36hgwsdvm1paabk-skia-aseprite-m102-861e4743af.drv' failed with exit code 1;
       last 25 log lines:
       > Current dir: /private/tmp/nix-build-skia-aseprite-m102-861e4743af.drv-0/source/lib/
       > Command: python3 /private/tmp/nix-build-skia-aseprite-m102-861e4743af.drv-0/source/gn/find_xcode_sysroot.py macosx
       > Returned 1.
       > stderr:
       >
       > Traceback (most recent call last):
       >   File "/private/tmp/nix-build-skia-aseprite-m102-861e4743af.drv-0/source/gn/find_xcode_sysroot.py", line 15, in <module>
       >     print(subprocess.check_output([
       >           ^^^^^^^^^^^^^^^^^^^^^^^^^
       >   File "/nix/store/3swy1vadi125g0c1vxqp8ykdr749803j-python3-3.12.4/lib/python3.12/subprocess.py", line 466, in check_output
       >     return run(*popenargs, stdout=PIPE, timeout=timeout, check=True,
       >            ^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^
       >   File "/nix/store/3swy1vadi125g0c1vxqp8ykdr749803j-python3-3.12.4/lib/python3.12/subprocess.py", line 548, in run
       >     with Popen(*popenargs, **kwargs) as process:
       >          ^^^^^^^^^^^^^^^^^^^^^^^^^^^
       >   File "/nix/store/3swy1vadi125g0c1vxqp8ykdr749803j-python3-3.12.4/lib/python3.12/subprocess.py", line 1026, in __init__
       >     self._execute_child(args, executable, preexec_fn, close_fds,
       >   File "/nix/store/3swy1vadi125g0c1vxqp8ykdr749803j-python3-3.12.4/lib/python3.12/subprocess.py", line 1955, in _execute_child
       >     raise child_exception_type(errno_num, err_msg, err_filename)
       > FileNotFoundError: [Errno 2] No such file or directory: 'xcrun'
       >
       > See //gn/BUILDCONFIG.gn:178:3: which caused the file to be included.
       >   "//gn/skia:default",
       >   ^------------------
       >
       For full logs, run 'nix log /nix/store/srml7zl7xq763758r36hgwsdvm1paabk-skia-aseprite-m102-861e4743af.drv'.
```
### Additional context

As this is a dependency of aseprite / aseprite-unfree, that package can't be built either.

The file causing the issue seems to be part of aseprite's fork of skia (which seems to be unmaintained):
https://github.com/aseprite/skia/blob/bbcd043092bfc6e3eaa7037202652155e6bd0722/gn/find_xcode_sysroot.py#L4

I can run the xcrun command from my shell, but since nix builds are reproducible, it can't pick it up...

### Notify maintainers

@orivej

### Metadata

Please run `nix-shell -p nix-info --run "nix-info -m"` and paste the result.
```console
$ nix run nixpkgs#nix-info -- -m

 - system: `"aarch64-darwin"`
 - host os: `Darwin 23.5.0, macOS 14.5`
 - multi-user?: `no`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.18.5`
 - nixpkgs: `not found` # (it's actually the latest unstable nixpkgs version)
```
---

Add a :+1: [reaction] to [issues you find important].

[reaction]: https://github.blog/2016-03-10-add-reactions-to-pull-requests-issues-and-comments/
[issues you find important]: https://github.com/NixOS/nixpkgs/issues?q=is%3Aissue+is%3Aopen+sort%3Areactions-%2B1-desc

---
GitHub: https://github.com/NixOS/nixpkgs/issues/332312
