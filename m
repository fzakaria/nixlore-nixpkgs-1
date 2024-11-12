From: "Dmitry Ivankov" <boltzmannrain@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/5] bazel_7: remove FHS wrapper for Linux, seems to not be needed
Date: Tue, 12 Nov 2024 15:06:54 +0000
Message-ID: <355451.patch.a61dbe68b0b0@nixpkgs.nixlore.dev>
In-Reply-To: <355451@nixpkgs.nixlore.dev>
References: <355451@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/355451/commits/a61dbe68b0b0ed62cdc38d8d523c8d9c3f78a441
X-GitHub-Login: boltzmannrain
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../tools/build-managers/bazel/bazel_7/default.nix    | 11 ++---------
 1 file changed, 2 insertions(+), 9 deletions(-)

diff --git a/pkgs/development/tools/build-managers/bazel/bazel_7/default.nix b/pkgs/development/tools/build-managers/bazel/bazel_7/default.nix
index 149f6bcd533d..59a25f4810dc 100644
--- a/pkgs/development/tools/build-managers/bazel/bazel_7/default.nix
+++ b/pkgs/development/tools/build-managers/bazel/bazel_7/default.nix
@@ -9,7 +9,6 @@
   writeShellApplication,
   makeBinaryWrapper,
   autoPatchelfHook,
-  buildFHSEnv,
   # this package (through the fixpoint glass)
   # TODO probably still need for tests at some point
   bazel_self,
@@ -157,19 +156,13 @@ let
     meta.sourceProvenance = with lib.sourceTypes; [ binaryNativeCode ];
   };
 
-  bazelFhs = buildFHSEnv {
-    name = "bazel";
-    targetPkgs = _: [ bazelBootstrap ];
-    runScript = "bazel";
-  };
-
   # A FOD that vendors the Bazel dependencies using Bazel's new vendor mode.
   # See https://bazel.build/versions/7.3.0/external/vendor for details.
   # Note that it may be possible to vendor less than the full set of deps in
   # the future, as this is approximately 16GB.
   bazelDeps =
     let
-      bazelForDeps = if stdenv.hostPlatform.isDarwin then bazelBootstrap else bazelFhs;
+      bazelForDeps = bazelBootstrap;
     in
     stdenv.mkDerivation {
       name = "bazelDeps";
@@ -728,6 +721,6 @@ stdenv.mkDerivation rec {
     # tests = callPackage ./tests.nix { inherit Foundation bazelDeps bazel_self; };
 
     # For ease of debugging
-    inherit bazelDeps bazelFhs bazelBootstrap;
+    inherit bazelDeps bazelBootstrap;
   };
 }
