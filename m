From: "FZDSLR" <FZDSLR@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: opencv4: Cross-compilation fails to generate Python bindings due to missing CMake flags
Date: Sun, 15 Sep 2024 11:12:57 +0000
Message-ID: <342044@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/342044
X-GitHub-Login: FZDSLR
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Describe the bug
When cross-compiling the opencv4 package (for remote deploy), the Python bindings are not generated. This results in the import cv2 statement failing in Python because the cv2 module is not available.

When checking the build log, found:

```
-- Found PythonLibs: /nix/store/l7jf5fk2prvjisdwwkfaqgvrslg9cm89-python3-loongarch64-unknown-linux-gnu-3.11.9/lib/libpython3.11.so>
-- Cannot probe for Python/Numpy support (because we are cross-compiling OpenCV)
-- If you want to enable Python/Numpy support, set the following variables:
--   PYTHON2_INCLUDE_PATH
--   PYTHON2_LIBRARIES (optional on Unix-like systems)
--   PYTHON2_NUMPY_INCLUDE_DIRS
--   PYTHON3_INCLUDE_PATH
--   PYTHON3_LIBRARIES (optional on Unix-like systems)
--   PYTHON3_NUMPY_INCLUDE_DIRS
-- Looking for ccache - not found
```
And adding

```
cmakeFlags = old.cmakeFlags ++ [
        "-DPYTHON3_INCLUDE_PATH=${python-self.python}/include/${python-self.python.libPrefix}"
        "-DPYTHON3_NUMPY_INCLUDE_DIRS=${python-self.numpy}/${python-self.python.sitePackages}/numpy/core/include"
      ];
```
to the pythonOverrides solves the problem.

### Steps To Reproduce
Steps to reproduce the behavior:

1. Set up a cross-compilation environment for the target platform
2. Attempt to cross-compile python with opencv4 package
3. After the build completes, try to import the cv2 module in Python

### Expected behavior
The opencv4 package should be cross-compiled with Python bindings, allowing import cv2 to succeed.

### Additional context

The message exists in https://github.com/opencv/opencv/blob/e1fec1562714eb41ae48f97310b254618a26d248/cmake/OpenCVDetectPython.cmake#L209

### Notify maintainers

@basvandijk

### Metadata
Please run `nix-shell -p nix-info --run "nix-info -m"` and paste the result.

```console
nix-shell -p nix-info --run "nix-info -m"
 - system: `"x86_64-linux"`
 - host os: `Linux 6.6.48, NixOS, 24.11 (Vicuna), 24.11.20240904.ad416d0`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.18.5`
 - nixpkgs: `/nix/store/6inj491lsap4ia7mmvn2gbh53jb27zq0-source`
```

---

Add a :+1: [reaction] to [issues you find important].

[reaction]: https://github.blog/2016-03-10-add-reactions-to-pull-requests-issues-and-comments/
[issues you find important]: https://github.com/NixOS/nixpkgs/issues?q=is%3Aissue+is%3Aopen+sort%3Areactions-%2B1-desc

---
GitHub: https://github.com/NixOS/nixpkgs/issues/342044
