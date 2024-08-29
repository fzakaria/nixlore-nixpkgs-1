From: "Alexander Flurie" <alex@flurie.net>
To: nixpkgs@nixlore.dev
Subject: [PATCH 02/11] make bazel bootstrap multi-platform
Date: Thu, 29 Aug 2024 20:49:32 +0000
Message-ID: <338264.patch.95a4a50c0907@nixpkgs.nixlore.dev>
In-Reply-To: <338264@nixpkgs.nixlore.dev>
References: <338264@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/338264/commits/95a4a50c0907d37a39672e0884e2a8ffa3192732
X-GitHub-Login: flurie
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../tools/build-managers/bazel/bazel_7/default.nix  | 13 +++++++++++--
 1 file changed, 11 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/tools/build-managers/bazel/bazel_7/default.nix b/pkgs/development/tools/build-managers/bazel/bazel_7/default.nix
index 4a457551785d..40be93c5b6b7 100644
--- a/pkgs/development/tools/build-managers/bazel/bazel_7/default.nix
+++ b/pkgs/development/tools/build-managers/bazel/bazel_7/default.nix
@@ -107,9 +107,18 @@ let
   # Bootstrap an existing Bazel so we can vendor deps with vendor mode
   bazel_bootstrap = stdenv.mkDerivation rec {
     name = "bazel_bootstrap";
-    src = fetchurl {
+    src = if stdenv.hostPlatform.system == "x86_64-linux" then fetchurl {
       url = "https://github.com/bazelbuild/bazel/releases/download/${version}/bazel_nojdk-${version}-linux-x86_64";
       hash = "sha256-05fHtz47OilpOVYawB17VRVEDpycfYTIHBmwYCOyPjI=";
+    } else if stdenv.hostPlatform.system == "aarch64-linux" then fetchurl {
+      url = "https://github.com/bazelbuild/bazel/releases/download/${version}/bazel_nojdk-${version}-linux-arm64";
+      hash = "sha256-olrlIia/oXWleXp12E+LGXv+F1m4/S4jj/t7p2/xGdM=";
+    } else if stdenv.hostPlatform.system == "x86_64-darwin" then fetchurl {
+      url = "https://github.com/bazelbuild/bazel/releases/download/${version}/bazel_nojdk-${version}-darwin-x86_64";
+      hash = "sha256-e5RRZTrhzoTMk2NRRl9m2K5+h1/+5mJNW2vF8h0uftc=";
+    } else fetchurl { # stdenv.hostPlatform.system == "aarch64-darwin"
+        url = "https://github.com/bazelbuild/bazel/releases/download/${version}/bazel_nojdk-${version}-darwin-arm64";
+        hash = "sha256-ciNBdqm+cIrNR1Wu2wt+wGGb6m9i9aE8LhRqL4BJ0Y4=";
     };
 
     nativeBuildInputs = defaultShellUtils;
@@ -681,7 +690,7 @@ stdenv.mkDerivation rec {
   passthru = {
     # Additional tests that check bazel’s functionality. Execute
     #
-    #     nix-build . -A bazel_73.tests
+    #     nix-build . -A bazel_7.tests
     #
     # in the nixpkgs checkout root to exercise them locally.
     # tests = callPackage ./tests.nix {
