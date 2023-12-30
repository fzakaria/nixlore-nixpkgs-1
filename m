From: "SomeoneSerge" <SomeoneSerge@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: opencv4.tests: passthru tests broken
Date: Sat, 30 Dec 2023 23:23:36 +0000
Message-ID: <277812@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/277812
X-GitHub-Login: SomeoneSerge
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Describe the bug

Encountered by Ofborg in https://github.com/NixOS/nixpkgs/pull/274860

### Steps To Reproduce
Steps to reproduce the behavior:
```bash
❯ nix run github:Mic92/nix-fast-build -- --flake github:NixOS/nixpkgs/master#legacyPackages.x86_64-linux.opencv4.tests
/build/source/modules/calib3d/test/test_usac.cpp:224: Failure                                                                                                                                                        
Expected: (num_found_inliers) > (0.8 * inl_size), actual: 17 vs 539.2                                                                                                                                                
[  FAILED  ] Calib3d/usac_Essential.accuracy/3, where GetParam() = USAC_FAST (67 ms)                                                                                                                                 
[ RUN      ] Calib3d/usac_Essential.accuracy/4, where GetParam() = USAC_MAGSAC                                                                                                                                       
/build/source/modules/calib3d/test/test_usac.cpp:224: Failure
Expected: (num_found_inliers) > (0.8 * inl_size), actual: 33 vs 420
/build/source/modules/calib3d/test/test_usac.cpp:224: Failure
Expected: (num_found_inliers) > (0.8 * inl_size), actual: 25 vs 539.2
/build/source/modules/calib3d/test/test_usac.cpp:224: Failure
Expected: (num_found_inliers) > (0.8 * inl_size), actual: 20 vs 779.2
[  FAILED  ] Calib3d/usac_Essential.accuracy/4, where GetParam() = USAC_MAGSAC (66 ms)
[ RUN      ] Calib3d/usac_Essential.maxiters/0, where GetParam() = USAC_DEFAULT
[       OK ] Calib3d/usac_Essential.maxiters/0 (5 ms) 
...
[----------] 10 tests from Calib3d/usac_Essential (336 ms total)

[----------] Global test environment tear-down
[==========] 151 tests from 63 test cases ran. (36441 ms total)
[  PASSED  ] 147 tests.
[  FAILED  ] 4 tests, listed below:
[  FAILED  ] usac_testUsacParams.accuracy
[  FAILED  ] Calib3d/usac_Essential.accuracy/0, where GetParam() = USAC_DEFAULT
[  FAILED  ] Calib3d/usac_Essential.accuracy/3, where GetParam() = USAC_FAST
[  FAILED  ] Calib3d/usac_Essential.accuracy/4, where GetParam() = USAC_MAGSAC
...
```
### Notify maintainers

@basvandijk

### Metadata
Please run `nix-shell -p nix-info --run "nix-info -m"` and paste the result.
```console
❯ nix flake metadata github:NixOS/nixpkgs/master
Resolved URL:  github:NixOS/nixpkgs/master
Locked URL:    github:NixOS/nixpkgs/9f434bd436e2bb5615827469ed651e30c26daada
Description:   A collection of packages for the Nix package manager
Path:          /nix/store/5aaqkp98b98zyjvmq594a7lnyxbhw8hy-source
Revision:      9f434bd436e2bb5615827469ed651e30c26daada
Last modified: 2023-12-30 22:22:45
```
---

Add a :+1: [reaction] to [issues you find important].

[reaction]: https://github.blog/2016-03-10-add-reactions-to-pull-requests-issues-and-comments/
[issues you find important]: https://github.com/NixOS/nixpkgs/issues?q=is%3Aissue+is%3Aopen+sort%3Areactions-%2B1-desc

---
GitHub: https://github.com/NixOS/nixpkgs/issues/277812
