From: "FliegendeWurst" <arne.keller@posteo.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/4] opencv4: use latest protobuf, remove no longer needed cross fix
Date: Thu, 02 Jan 2025 08:17:46 +0000
Message-ID: <370155.patch.26d1630bae2c@nixpkgs.nixlore.dev>
In-Reply-To: <370155@nixpkgs.nixlore.dev>
References: <370155@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/370155/commits/26d1630bae2ca44958a40ae81cf8de900738a163
X-GitHub-Login: FliegendeWurst
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/libraries/opencv/4.x.nix | 5 ++---
 1 file changed, 2 insertions(+), 3 deletions(-)

diff --git a/pkgs/development/libraries/opencv/4.x.nix b/pkgs/development/libraries/opencv/4.x.nix
index e05c1f65dd12..dc7883b27c88 100644
--- a/pkgs/development/libraries/opencv/4.x.nix
+++ b/pkgs/development/libraries/opencv/4.x.nix
@@ -12,7 +12,7 @@
 , glib
 , glog
 , gflags
-, protobuf_21
+, protobuf_29
 , config
 , ocl-icd
 , buildPackages
@@ -308,7 +308,7 @@ effectiveStdenv.mkDerivation {
     glib
     glog
     pcre2
-    protobuf_21
+    protobuf_29
     zlib
   ] ++ optionals enablePython [
     pythonPackages.python
@@ -419,7 +419,6 @@ effectiveStdenv.mkDerivation {
     (cmakeBool "OPENCV_GENERATE_PKGCONFIG" true)
     (cmakeBool "WITH_OPENMP" true)
     (cmakeBool "BUILD_PROTOBUF" false)
-    (cmakeOptionType "path" "Protobuf_PROTOC_EXECUTABLE" (getExe buildPackages.protobuf_21))
     (cmakeBool "PROTOBUF_UPDATE_FILES" true)
     (cmakeBool "OPENCV_ENABLE_NONFREE" enableUnfree)
     (cmakeBool "BUILD_TESTS" runAccuracyTests)
