From: "different-name" <different-name@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Build failure: rpcs3
Date: Sat, 31 May 2025 04:29:39 +0000
Message-ID: <412567@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/412567
X-GitHub-Login: different-name
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Nixpkgs version

- Unstable (25.11)

### Steps to reproduce

Build with cudaSupport enabled, e.g.:
1. Set `nixpkgs.config.cudaSupport` to `true`
2. Add `rpcs3` to system packages

### Can Hydra reproduce this build failure?

No, Hydra cannot reproduce this build failure.

### Link to Hydra build job

_No response_

### Relevant log output

```console
-- RPCS3: using system OpenCV
CMake Warning (dev) at 3rdparty/glslang/glslang/CMakeLists.txt:197 (find_package):
  Policy CMP0146 is not set: The FindCUDA module is removed.  Run "cmake
  --help-policy CMP0146" for policy details.  Use the cmake_policy command to
  set the policy and suppress this warning.

Call Stack (most recent call first):
  /nix/store/3lj58lqpqsnzcl2jl4vbx8jjg8y219f4-opencv-4.11.0/lib/cmake/opencv4/OpenCVConfig.cmake:108 (find_host_package)
  3rdparty/opencv/CMakeLists.txt:7 (find_package)
This warning is for project developers.  Use -Wno-dev to suppress it.

CMake Error at /nix/store/wphngc22a7aphbp5pi5jqmqlsqmisgn5-cmake-3.31.6/share/cmake-3.31/Modules/FindCUDA.cmake:883 (message):
  Specify CUDA_TOOLKIT_ROOT_DIR
Call Stack (most recent call first):
  3rdparty/glslang/glslang/CMakeLists.txt:197 (find_package)
  /nix/store/3lj58lqpqsnzcl2jl4vbx8jjg8y219f4-opencv-4.11.0/lib/cmake/opencv4/OpenCVConfig.cmake:108 (find_host_package)
  3rdparty/opencv/CMakeLists.txt:7 (find_package)


-- Configuring incomplete, errors occurred!
```

### Additional context

I was able to solve the problem by setting the `CUDA_TOOLCIT_ROOT_DIR` cmake flag like so:
```nix
nixpkgs.overlays = [
  (final: prev: {
    rpcs3 = prev.rpcs3.overrideAttrs (old: {
      cmakeFlags =
        old.cmakeFlags
        ++ [
          "-DCUDA_TOOLKIT_ROOT_DIR=${prev.cudaPackages.cudatoolkit}"
        ];
    });
  })
];
```

I was not able to accurately fill out the hydra build section, as the search function is down

### System metadata

 - system: `"x86_64-linux"`
 - host os: `Linux 6.14.7-zen1, NixOS, 25.11 (Xantusia), 25.11.20250523.063f43f`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.28.3`
 - nixpkgs: `/nix/store/khwrmv3vkmc60ig18h90rf0iadis95na-source`

### Notify maintainers

@abbradar @neonfuz @ilian @vs49688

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
GitHub: https://github.com/NixOS/nixpkgs/issues/412567
