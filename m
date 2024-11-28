From: "lromor" <lromor@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: bazel_7: Inconsistent behavior between `nix-shell` and `nix develop`
Date: Thu, 28 Nov 2024 16:49:55 +0000
Message-ID: <359895@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/359895
X-GitHub-Login: lromor
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## Describe the bug

Setting up a bazel environment using `nix-shell` and `nix develop` produces very different results.

## Steps To Reproduce

Steps to reproduce the behavior:

1. Checkout: https://github.com/lromor/nix-flake-bazel-issue.
2. Run `nix develop` and `bazel fetch`. The command fails with:
```
Starting local Bazel server and connecting to it...
ERROR: Error computing the main repository mapping: MODULE.bazel expected but not found at .cache/bazel/_bazel_user/a90ccea912d5ae8671f8bec43ac7772f/external/foo~/MODULE.bazel: .cache/bazel/_bazel_user/a90ccea912d5ae8671f8bec43ac7772f/external/foo~/MODULE.bazel (No such file or directory)
```
or sometimes:
```
ERROR: module extension "toolchains" from "@@rules_java~//java:extensions.bzl" does not generate repository "remote_jdk8_linux_toolchain_config_repo", yet it is imported as "remote_jdk8_linux_toolchain_config_repo" in the usage at https://bcr.bazel.build/modules/rules_java/7.6.5/MODULE.bazel:20:27 (did you mean 'remotejdk11_linux_toolchain_config_repo'?)
```
## Expected behavior

Expect the command to complete successfully, same as in: `nix-shell`, `bazel fetch`.
```
Starting local Bazel server and connecting to it...
DEBUG:  .cache/bazel/_bazel_user/a90ccea912d5ae8671f8bec43ac7772f/external/rules_jvm_external~/coursier.bzl:486:22: The inputs to rules_jvm_external~~maven~rules_jvm_external_deps_install.json have changed, but the lock file has not been regenerated. Consider running 'bazel run @unpinned_rules_jvm_external~~maven~rules_jvm_external_deps//:pin'
INFO: All external dependencies fetched successfully.
```
## Notify maintainers

@mboes
@avdv
@uri-canva

---

Note for maintainers: Please tag this issue in your PR.

---

Add a :+1: [reaction] to [issues you find important].

[reaction]: https://github.blog/2016-03-10-add-reactions-to-pull-requests-issues-and-comments/
[issues you find important]: https://github.com/NixOS/nixpkgs/issues?q=is%3Aissue+is%3Aopen+sort%3Areactions-%2B1-desc

---
GitHub: https://github.com/NixOS/nixpkgs/issues/359895
