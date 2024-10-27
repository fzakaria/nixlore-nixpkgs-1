From: "fliiiix" <fliiiix@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Build failure: gbenchmark 32bit
Date: Sun, 27 Oct 2024 11:05:00 +0000
Message-ID: <351625@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/351625
X-GitHub-Login: fliiiix
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Steps To Reproduce

Steps to reproduce the behavior:
1. nix-build -A gbenchmark --argstr system i686-linux

### Build log
```
-- Performing Test HAVE_PTHREAD_AFFINITY -- success
CMake Error at CMakeLists.txt:343 (find_package):
  Could not find a package configuration file provided by "GTest" with any of
  the following names:

    GTestConfig.cmake
    gtest-config.cmake

  Add the installation prefix of "GTest" to CMAKE_PREFIX_PATH or set
  "GTest_DIR" to a directory containing one of the above files.  If "GTest"
  provides a separate development package or SDK, be sure it has been
  installed.


-- Configuring incomplete, errors occurred!
```
### Additional context

CMake requires gtest to configure even if test do not run.
This is a combination of:
- dd4290f5802fc4e7c96e93452dedfe4bf9b71321 by @K900 disabling checks for 32bit
- 449f466945ccedb675c6e8060f4a2b03ef9d4766 by @emilazy devendoring gtest

I guess the easy fix is to move `gtest` just into `nativeBuildInputs`.
Or patch the find_package in case of a 32bit build.

Or enable tests on 32bit? Maybe the newer version fixed the precision issues?
I don't have a real 32bit system to test but at least the test run with
`nix-build -A gbenchmark --argstr system i686-linux` on a 64bit system (see metadata).

Mostly looking for advice i can propose a fix for all 3 scenarios if needed.
@abbradar This pr should/could be closed right https://github.com/NixOS/nixpkgs/pull/335907 i was a bit confused by it, since the version on master is already 1.9.0.

### Notify maintainers

@K900, @emilazy, @abbradar

### Metadata

 - system: `"x86_64-linux"`
 - host os: `Linux 6.8.0-45-generic, Ubuntu, 22.04.4 LTS (Jammy Jellyfish), nobuild`
 - multi-user?: `no`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.24.9`
 - nixpkgs: `/home/l33tname/.nix-defexpr/channels/nixpkgs`

---

Add a :+1: [reaction] to [issues you find important].

[reaction]: https://github.blog/2016-03-10-add-reactions-to-pull-requests-issues-and-comments/
[issues you find important]: https://github.com/NixOS/nixpkgs/issues?q=is%3Aissue+is%3Aopen+sort%3Areactions-%2B1-desc

---
GitHub: https://github.com/NixOS/nixpkgs/issues/351625
