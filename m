From: "Melody Kelly" <melody@melody.blue>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] opencv: use c++ 17 to fix protobuf support
Date: Sun, 02 Mar 2025 09:58:23 +0000
Message-ID: <386339.patch.fbced4e70d46@nixpkgs.nixlore.dev>
In-Reply-To: <386339@nixpkgs.nixlore.dev>
References: <386339@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/386339/commits/fbced4e70d4663a5b5c7c317fe4dfe899c6b8d66
X-GitHub-Login: ZeroEcks
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

fixes #386327
---
 pkgs/development/libraries/opencv/4.x.nix | 1 +
 1 file changed, 1 insertion(+)

diff --git a/pkgs/development/libraries/opencv/4.x.nix b/pkgs/development/libraries/opencv/4.x.nix
index dd9a3fd73bb2..bb187a70b395 100644
--- a/pkgs/development/libraries/opencv/4.x.nix
+++ b/pkgs/development/libraries/opencv/4.x.nix
@@ -417,6 +417,7 @@ effectiveStdenv.mkDerivation {
     (cmakeBool "OPENCV_GENERATE_PKGCONFIG" true)
     (cmakeBool "WITH_OPENMP" true)
     (cmakeBool "BUILD_PROTOBUF" false)
+    (cmakeFeature "CMAKE_CXX_STANDARD" "17") # required to enable protobuf
     (cmakeBool "PROTOBUF_UPDATE_FILES" true)
     (cmakeBool "OPENCV_ENABLE_NONFREE" enableUnfree)
     (cmakeBool "BUILD_TESTS" runAccuracyTests)
