From: "Dmitry Ivankov" <boltzmannrain@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] bazel_7: cleanup dead files
Date: Thu, 05 Dec 2024 20:55:15 +0000
Message-ID: <362199.patch.e34631a0695b@nixpkgs.nixlore.dev>
In-Reply-To: <362199@nixpkgs.nixlore.dev>
References: <362199@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/362199/commits/e34631a0695b7bb875a3748edd0cff7d7486d547
X-GitHub-Login: boltzmannrain
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

There are some unused patch files and files related to tests that
aren't used, were likely copied from `bazel_6` but weren't make to work.

It is quite possible that https://github.com/bazelbuild/examples won't
be a good fit to test recent bazel versions so better cleanup
non-working code and remain open for any working way to add tests.
The deleted stuff still remains in git history and in bazel 6 and below
packages for reference if needed.
---
 .../bazel/bazel_7/MODULE.bazel.lock           | 9445 -----------------
 .../bazel/bazel_7/bazel-repository-cache.nix  |  178 -
 .../bazel/bazel_7/cpp-test-MODULE.bazel       |    7 -
 .../bazel/bazel_7/cpp-test-MODULE.bazel.lock  | 3221 ------
 .../build-managers/bazel/bazel_7/cpp-test.nix |   85 -
 .../build-managers/bazel/bazel_7/default.nix  |   12 +-
 .../bazel/bazel_7/java-test.nix               |   89 -
 .../bazel_7/protobuf-test.MODULE.bazel.lock   | 3224 ------
 .../bazel/bazel_7/protobuf-test.nix           |  166 -
 .../bazel/bazel_7/strict_proto_deps.patch     |   21 -
 .../build-managers/bazel/bazel_7/tests.nix    |  173 -
 .../trim-last-argument-to-gcc-if-empty.patch  |   17 -
 12 files changed, 2 insertions(+), 16636 deletions(-)
 delete mode 100644 pkgs/development/tools/build-managers/bazel/bazel_7/MODULE.bazel.lock
 delete mode 100644 pkgs/development/tools/build-managers/bazel/bazel_7/bazel-repository-cache.nix
 delete mode 100644 pkgs/development/tools/build-managers/bazel/bazel_7/cpp-test-MODULE.bazel
 delete mode 100644 pkgs/development/tools/build-managers/bazel/bazel_7/cpp-test-MODULE.bazel.lock
 delete mode 100644 pkgs/development/tools/build-managers/bazel/bazel_7/cpp-test.nix
 delete mode 100644 pkgs/development/tools/build-managers/bazel/bazel_7/java-test.nix
 delete mode 100644 pkgs/development/tools/build-managers/bazel/bazel_7/protobuf-test.MODULE.bazel.lock
 delete mode 100644 pkgs/development/tools/build-managers/bazel/bazel_7/protobuf-test.nix
 delete mode 100644 pkgs/development/tools/build-managers/bazel/bazel_7/strict_proto_deps.patch
 delete mode 100644 pkgs/development/tools/build-managers/bazel/bazel_7/tests.nix
 delete mode 100644 pkgs/development/tools/build-managers/bazel/bazel_7/trim-last-argument-to-gcc-if-empty.patch

[nixlore: this patch is 1071870 bytes, so its hunks are left out. The file headers below are complete.]

diff --git a/pkgs/development/tools/build-managers/bazel/bazel_7/MODULE.bazel.lock b/pkgs/development/tools/build-managers/bazel/bazel_7/MODULE.bazel.lock
diff --git a/pkgs/development/tools/build-managers/bazel/bazel_7/bazel-repository-cache.nix b/pkgs/development/tools/build-managers/bazel/bazel_7/bazel-repository-cache.nix
diff --git a/pkgs/development/tools/build-managers/bazel/bazel_7/cpp-test-MODULE.bazel b/pkgs/development/tools/build-managers/bazel/bazel_7/cpp-test-MODULE.bazel
diff --git a/pkgs/development/tools/build-managers/bazel/bazel_7/cpp-test-MODULE.bazel.lock b/pkgs/development/tools/build-managers/bazel/bazel_7/cpp-test-MODULE.bazel.lock
diff --git a/pkgs/development/tools/build-managers/bazel/bazel_7/cpp-test.nix b/pkgs/development/tools/build-managers/bazel/bazel_7/cpp-test.nix
diff --git a/pkgs/development/tools/build-managers/bazel/bazel_7/default.nix b/pkgs/development/tools/build-managers/bazel/bazel_7/default.nix
diff --git a/pkgs/development/tools/build-managers/bazel/bazel_7/java-test.nix b/pkgs/development/tools/build-managers/bazel/bazel_7/java-test.nix
diff --git a/pkgs/development/tools/build-managers/bazel/bazel_7/protobuf-test.MODULE.bazel.lock b/pkgs/development/tools/build-managers/bazel/bazel_7/protobuf-test.MODULE.bazel.lock
diff --git a/pkgs/development/tools/build-managers/bazel/bazel_7/protobuf-test.nix b/pkgs/development/tools/build-managers/bazel/bazel_7/protobuf-test.nix
diff --git a/pkgs/development/tools/build-managers/bazel/bazel_7/strict_proto_deps.patch b/pkgs/development/tools/build-managers/bazel/bazel_7/strict_proto_deps.patch
diff --git a/pkgs/development/tools/build-managers/bazel/bazel_7/tests.nix b/pkgs/development/tools/build-managers/bazel/bazel_7/tests.nix
diff --git a/pkgs/development/tools/build-managers/bazel/bazel_7/trim-last-argument-to-gcc-if-empty.patch b/pkgs/development/tools/build-managers/bazel/bazel_7/trim-last-argument-to-gcc-if-empty.patch

The whole patch: https://github.com/NixOS/nixpkgs/commit/e34631a0695b7bb875a3748edd0cff7d7486d547.patch
