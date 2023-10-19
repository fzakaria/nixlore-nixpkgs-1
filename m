From: "Guillaume Maudoux" <guillaume.maudoux@tweag.io>
To: nixpkgs@nixlore.dev
Subject: [PATCH 24/40] bazel_7: 7.0.0rc7 -> 7.0.0
Date: Thu, 19 Oct 2023 22:05:08 +0000
Message-ID: <262152.patch.2a92a2304a7a@nixpkgs.nixlore.dev>
In-Reply-To: <262152@nixpkgs.nixlore.dev>
References: <262152@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/262152/commits/2a92a2304a7adc7d92064bc26ddef87bfb29429b
X-GitHub-Login: layus
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../tools/build-managers/bazel/bazel_7/default.nix  | 13 ++++---------
 1 file changed, 4 insertions(+), 9 deletions(-)

diff --git a/pkgs/development/tools/build-managers/bazel/bazel_7/default.nix b/pkgs/development/tools/build-managers/bazel/bazel_7/default.nix
index af2f79c5fe41..266c56c5458c 100644
--- a/pkgs/development/tools/build-managers/bazel/bazel_7/default.nix
+++ b/pkgs/development/tools/build-managers/bazel/bazel_7/default.nix
@@ -58,23 +58,18 @@
 }@args:
 
 let
-  #version = "7.0.0-pre.20231011.2";
-  version = "7.0.0rc7";
+  version = "7.0.0";
   sourceRoot = ".";
 
   src = fetchurl {
-    #url = "https://github.com/bazelbuild/bazel/releases/download/${version}/bazel-${version}-dist.zip";
-    #hash = "sha256-3kwNnFPGyRLBKSSzsa+pTNAHowH+fLjtwxiSY8RkbQc=";
-    url = "https://releases.bazel.build/7.0.0/rc7/bazel-${version}-dist.zip";
-    hash = "sha256-stJ/X8kqeqKUXAtH4doaXv04f5Kl6FPycGZdEgRDj1Y=";
+    url = "https://github.com/bazelbuild/bazel/releases/download/${version}/bazel-${version}-dist.zip";
+    hash = "sha256-R35U9jdAAfQ5qUcbod6deCTa8SnblVEISezF4ZzogXA=";
   };
 
   # Use builtins.fetchurl to avoid IFD, in particular on hydra
   lockfile = builtins.fetchurl {
-    #url = "https://raw.githubusercontent.com/bazelbuild/bazel/${version}/MODULE.bazel.lock";
-    #sha256 = "sha256:0wdwkfq3mrg4dxvmq2prdsj1i5jyql8jc2wf3wx948cnc10pbfy7";
     url = "https://raw.githubusercontent.com/bazelbuild/bazel/release-${version}/MODULE.bazel.lock";
-    sha256 = "sha256:15yfks5j63ak3gwjr7iggxybwvd1qvpp2mc4ndsmlacmwl4yj4z7";
+    sha256 = "sha256-5xPpCeWVKVp1s4RVce/GoW2+fH8vniz5G1MNI4uezpc=";
   };
 
   # Two-in-one format
