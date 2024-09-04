From: "Alyssa Ross" <hi@alyssa.is>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/4] opencv4: unpin protobuf
Date: Wed, 04 Sep 2024 21:31:58 +0000
Message-ID: <339631.patch.c92fcb3c5a96@nixpkgs.nixlore.dev>
In-Reply-To: <339631@nixpkgs.nixlore.dev>
References: <339631@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/339631/commits/c92fcb3c5a96ff8065d4fa158b7b6b9b03dad70d
X-GitHub-Login: alyssais
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/libraries/opencv/4.x.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/development/libraries/opencv/4.x.nix b/pkgs/development/libraries/opencv/4.x.nix
index cca9e8ae1c74..b5bda8dd2812 100644
--- a/pkgs/development/libraries/opencv/4.x.nix
+++ b/pkgs/development/libraries/opencv/4.x.nix
@@ -11,7 +11,7 @@
 , boost
 , glib
 , gflags
-, protobuf_21
+, protobuf
 , config
 , ocl-icd
 , buildPackages
@@ -302,7 +302,7 @@ effectiveStdenv.mkDerivation {
     gflags
     glib
     pcre2
-    protobuf_21
+    protobuf
     zlib
   ] ++ lib.optionals enablePython [
     pythonPackages.python
@@ -408,7 +408,7 @@ effectiveStdenv.mkDerivation {
     "-DOPENCV_GENERATE_PKGCONFIG=ON"
     "-DWITH_OPENMP=ON"
     "-DBUILD_PROTOBUF=OFF"
-    "-DProtobuf_PROTOC_EXECUTABLE=${lib.getExe buildPackages.protobuf_21}"
+    "-DProtobuf_PROTOC_EXECUTABLE=${lib.getExe buildPackages.protobuf}"
     "-DPROTOBUF_UPDATE_FILES=ON"
     "-DOPENCV_ENABLE_NONFREE=${printEnabled enableUnfree}"
     "-DBUILD_TESTS=${printEnabled runAccuracyTests}"
