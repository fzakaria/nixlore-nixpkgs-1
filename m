From: "Cryolitia" <Cryolitia@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Build failure: cross compilation onnxruntime
Date: Mon, 22 Apr 2024 16:02:53 +0000
Message-ID: <306042@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/306042
X-GitHub-Login: Cryolitia
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Steps To Reproduce

`nix build nixpkgs#pkgsCross.aarch64-multiplatform.onnxruntime -v -L` on x86_64-linux

### Build log
```
onnxruntime-aarch64-unknown-linux-gnu> CMake Warning at CMakeLists.txt:1559 (message):
onnxruntime-aarch64-unknown-linux-gnu>   MPI and NCCL disabled on Win build.
onnxruntime-aarch64-unknown-linux-gnu>
onnxruntime-aarch64-unknown-linux-gnu> -- Looking for clock_gettime in rt
onnxruntime-aarch64-unknown-linux-gnu> -- Looking for clock_gettime in rt - found
onnxruntime-aarch64-unknown-linux-gnu> -- Python Build is enabled
onnxruntime-aarch64-unknown-linux-gnu> -- Found pybind11: /nix/store/6awycaxs0a0q53yxlnwbq90vn4n3ggfr-python3.11-pybind11-2.12.0-aarch64-unknown-linux-gnu/include (found version "")
onnxruntime-aarch64-unknown-linux-gnu> -- Configuring done (7.7s)
onnxruntime-aarch64-unknown-linux-gnu> CMake Error at onnxruntime_unittests.cmake:61 (target_link_libraries):
onnxruntime-aarch64-unknown-linux-gnu>   Target "onnxruntime_test_all" links to:
onnxruntime-aarch64-unknown-linux-gnu>     GTest::gtest
onnxruntime-aarch64-unknown-linux-gnu>   but the target was not found.  Possible reasons include:
onnxruntime-aarch64-unknown-linux-gnu>     * There is a typo in the target name.
onnxruntime-aarch64-unknown-linux-gnu>     * A find_package call is missing for an IMPORTED target.
onnxruntime-aarch64-unknown-linux-gnu>     * An ALIAS target is missing.
onnxruntime-aarch64-unknown-linux-gnu> Call Stack (most recent call first):
onnxruntime-aarch64-unknown-linux-gnu>   onnxruntime_unittests.cmake:820 (AddTest)
onnxruntime-aarch64-unknown-linux-gnu>   CMakeLists.txt:1693 (include)
onnxruntime-aarch64-unknown-linux-gnu>
onnxruntime-aarch64-unknown-linux-gnu> CMake Error at onnxruntime_unittests.cmake:57 (target_link_libraries):
onnxruntime-aarch64-unknown-linux-gnu>   Target "onnxruntime_shared_lib_test" links to:
onnxruntime-aarch64-unknown-linux-gnu>     GTest::gtest
onnxruntime-aarch64-unknown-linux-gnu>   but the target was not found.  Possible reasons include:
onnxruntime-aarch64-unknown-linux-gnu>     * There is a typo in the target name.
onnxruntime-aarch64-unknown-linux-gnu>     * A find_package call is missing for an IMPORTED target.
onnxruntime-aarch64-unknown-linux-gnu>     * An ALIAS target is missing.
onnxruntime-aarch64-unknown-linux-gnu> Call Stack (most recent call first):
onnxruntime-aarch64-unknown-linux-gnu>   onnxruntime_unittests.cmake:1258 (AddTest)
onnxruntime-aarch64-unknown-linux-gnu>   CMakeLists.txt:1693 (include)
onnxruntime-aarch64-unknown-linux-gnu>
onnxruntime-aarch64-unknown-linux-gnu> CMake Error at onnxruntime_unittests.cmake:57 (target_link_libraries):
onnxruntime-aarch64-unknown-linux-gnu>   Target "onnxruntime_global_thread_pools_test" links to:
onnxruntime-aarch64-unknown-linux-gnu>     GTest::gtest
onnxruntime-aarch64-unknown-linux-gnu>   but the target was not found.  Possible reasons include:
onnxruntime-aarch64-unknown-linux-gnu>     * There is a typo in the target name.
onnxruntime-aarch64-unknown-linux-gnu>     * A find_package call is missing for an IMPORTED target.
onnxruntime-aarch64-unknown-linux-gnu>     * An ALIAS target is missing.
onnxruntime-aarch64-unknown-linux-gnu> Call Stack (most recent call first):
onnxruntime-aarch64-unknown-linux-gnu>   onnxruntime_unittests.cmake:1289 (AddTest)
onnxruntime-aarch64-unknown-linux-gnu>   CMakeLists.txt:1693 (include)
onnxruntime-aarch64-unknown-linux-gnu>
onnxruntime-aarch64-unknown-linux-gnu> CMake Error at onnxruntime_unittests.cmake:1366 (target_link_libraries):
onnxruntime-aarch64-unknown-linux-gnu>   Target "onnxruntime_mlas_test" links to:
onnxruntime-aarch64-unknown-linux-gnu>     GTest::gtest
onnxruntime-aarch64-unknown-linux-gnu>   but the target was not found.  Possible reasons include:
onnxruntime-aarch64-unknown-linux-gnu>     * There is a typo in the target name.
onnxruntime-aarch64-unknown-linux-gnu>     * A find_package call is missing for an IMPORTED target.
onnxruntime-aarch64-unknown-linux-gnu>     * An ALIAS target is missing.
onnxruntime-aarch64-unknown-linux-gnu> Call Stack (most recent call first):
onnxruntime-aarch64-unknown-linux-gnu>   CMakeLists.txt:1693 (include)
onnxruntime-aarch64-unknown-linux-gnu>
onnxruntime-aarch64-unknown-linux-gnu> CMake Error at onnxruntime_unittests.cmake:57 (target_link_libraries):
onnxruntime-aarch64-unknown-linux-gnu>   Target "onnxruntime_customopregistration_test" links to:
onnxruntime-aarch64-unknown-linux-gnu>     GTest::gtest
onnxruntime-aarch64-unknown-linux-gnu>   but the target was not found.  Possible reasons include:
onnxruntime-aarch64-unknown-linux-gnu>     * There is a typo in the target name.
onnxruntime-aarch64-unknown-linux-gnu>     * A find_package call is missing for an IMPORTED target.
onnxruntime-aarch64-unknown-linux-gnu>     * An ALIAS target is missing.
onnxruntime-aarch64-unknown-linux-gnu> Call Stack (most recent call first):
onnxruntime-aarch64-unknown-linux-gnu>   onnxruntime_unittests.cmake:1549 (AddTest)
onnxruntime-aarch64-unknown-linux-gnu>   CMakeLists.txt:1693 (include)
onnxruntime-aarch64-unknown-linux-gnu>
onnxruntime-aarch64-unknown-linux-gnu> CMake Error at onnxruntime_unittests.cmake:57 (target_link_libraries):
onnxruntime-aarch64-unknown-linux-gnu>   Target "onnxruntime_logging_apis_test" links to:
onnxruntime-aarch64-unknown-linux-gnu>     GTest::gtest
onnxruntime-aarch64-unknown-linux-gnu>   but the target was not found.  Possible reasons include:
onnxruntime-aarch64-unknown-linux-gnu>     * There is a typo in the target name.
onnxruntime-aarch64-unknown-linux-gnu>     * A find_package call is missing for an IMPORTED target.
onnxruntime-aarch64-unknown-linux-gnu>     * An ALIAS target is missing.
onnxruntime-aarch64-unknown-linux-gnu> Call Stack (most recent call first):
onnxruntime-aarch64-unknown-linux-gnu>   onnxruntime_unittests.cmake:1638 (AddTest)
onnxruntime-aarch64-unknown-linux-gnu>   CMakeLists.txt:1693 (include)
onnxruntime-aarch64-unknown-linux-gnu>
onnxruntime-aarch64-unknown-linux-gnu> -- Generating done (0.2s)
onnxruntime-aarch64-unknown-linux-gnu> CMake Warning:
onnxruntime-aarch64-unknown-linux-gnu>   Manually-specified variables were not used by the project:
onnxruntime-aarch64-unknown-linux-gnu>     CMAKE_EXPORT_NO_PACKAGE_REGISTRY
onnxruntime-aarch64-unknown-linux-gnu>     PYBIND11_PYTHONLIBS_OVERWRITE
onnxruntime-aarch64-unknown-linux-gnu>     PYTHON_INCLUDE_DIR
onnxruntime-aarch64-unknown-linux-gnu>     PYTHON_SITE_PACKAGES
onnxruntime-aarch64-unknown-linux-gnu>
onnxruntime-aarch64-unknown-linux-gnu> CMake Generate step failed.  Build files cannot be regenerated correctly.
```
### Additional context

Add any other context about the problem here.

### Notify maintainers

@jonringer @puffnfresh @ck3d @cbourjau

Additionally CC recently committer and reviewer(sorry for bother): @autrimpo @SomeoneSerge

### Metadata

Please run `nix-shell -p nix-info --run "nix-info -m"` and paste the result.
```console
 - system: `"x86_64-linux"`
 - host os: `Linux 6.8.6-zen1, NixOS, 24.05 (Uakari), 24.05.20240419.5c24cf2`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.18.2`
 - channels(root): `"nixos, nixpkgs"`
 - nixpkgs: `/home/cryolitia/.nix-defexpr/channels/nixpkgs`
```
---

Add a :+1: [reaction] to [issues you find important].

[reaction]: https://github.blog/2016-03-10-add-reactions-to-pull-requests-issues-and-comments/
[issues you find important]: https://github.com/NixOS/nixpkgs/issues?q=is%3Aissue+is%3Aopen+sort%3Areactions-%2B1-desc

---
GitHub: https://github.com/NixOS/nixpkgs/issues/306042
