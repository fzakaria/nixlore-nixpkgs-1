From: "Henner Zeller" <h.zeller@acm.org>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] bazel_7: provide hashes for all 7.x releases.
Date: Mon, 31 Mar 2025 17:41:32 +0000
Message-ID: <394966.patch.1bd2125b7bdc@nixpkgs.nixlore.dev>
In-Reply-To: <394966@nixpkgs.nixlore.dev>
References: <394966@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/394966/commits/1bd2125b7bdcb74f70a7e9395226d0b0b39d1673
X-GitHub-Login: hzeller
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Some projects like to use or pin a very particular bazel version
(partially as different versions might create different *.lock files).

This makes the hashes of all non-release-candidate of bazel_7
available. This allows to easily use a particular version by choice
of an option override.
---
 .../build-managers/bazel/bazel_7/default.nix    | 17 ++++++++++++++++-
 1 file changed, 16 insertions(+), 1 deletion(-)

diff --git a/pkgs/development/tools/build-managers/bazel/bazel_7/default.nix b/pkgs/development/tools/build-managers/bazel/bazel_7/default.nix
index 613f04f84c91..aacb6765f95a 100644
--- a/pkgs/development/tools/build-managers/bazel/bazel_7/default.nix
+++ b/pkgs/development/tools/build-managers/bazel/bazel_7/default.nix
@@ -52,7 +52,22 @@ let
 
   src = fetchurl {
     url = "https://github.com/bazelbuild/bazel/releases/download/${version}/bazel-${version}-dist.zip";
-    hash = "sha256-eQKNB38G8ziDuorzoj5Rne/DZQL22meVLrdK0z7B2FI=";
+    hash =
+      {
+        # Hashes of all non-release candidate public releases of bazel 7
+        # as some projects like to pin/use a very particular version; this
+        # makes them easily accessible with an option override.
+        #
+        # With the availability of a range of versions, maybe we can even use
+        # that for a nix-backed `baselisk` functionality ?
+        "7.3.1" = "sha256-8FAfkMn8dM1pM9vcWeF7jWJy1sCfi448QomFxYlxR8c=";
+        "7.3.2" = "sha256-jCRJCmRFsA63agStuwFy9cUbHtuu7vkf9/PH6Gx5If8=";
+        "7.4.0" = "sha256-GY1wu3O5O7K2MMJv6wjE+DLnUgwjkHdmcqhT1o9G9Cg=";
+        "7.4.1" = "sha256-gzhmGLxIn02jYmbvJiDsZKUmxobPBwQTMsr/fJU6+vU=";
+        "7.5.0" = "sha256-nT2bdM88u6BAGHTDofcO/GUxh400FGsi1P0gknbvr90=";
+        "7.6.0" = "sha256-eQKNB38G8ziDuorzoj5Rne/DZQL22meVLrdK0z7B2FI=";
+      }
+      .${version} or (throw "No hash for ${version} available yet; please add.");
   };
 
   defaultShellUtils =
