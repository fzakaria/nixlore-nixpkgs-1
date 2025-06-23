From: "Melody Kelly" <melody@melody.blue>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] opencv: use c++ 17 to fix protobuf support
Date: Mon, 23 Jun 2025 18:04:36 +0000
Message-ID: <419335.patch.3eb8b879ace7@nixpkgs.nixlore.dev>
In-Reply-To: <419335@nixpkgs.nixlore.dev>
References: <419335@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/419335/commits/3eb8b879ace75d30c7bd5f4a73d98d2a004746c9
X-GitHub-Login: ConnorBaker
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

fixes #386327

(cherry picked from commit fbced4e70d4663a5b5c7c317fe4dfe899c6b8d66)
---
 pkgs/development/libraries/opencv/4.x.nix | 1 +
 1 file changed, 1 insertion(+)

diff --git a/pkgs/development/libraries/opencv/4.x.nix b/pkgs/development/libraries/opencv/4.x.nix
index d79a343a2c04..447bf2fd82ff 100644
--- a/pkgs/development/libraries/opencv/4.x.nix
+++ b/pkgs/development/libraries/opencv/4.x.nix
@@ -468,6 +468,7 @@ effectiveStdenv.mkDerivation {
       (cmakeBool "OPENCV_GENERATE_PKGCONFIG" true)
       (cmakeBool "WITH_OPENMP" true)
       (cmakeBool "BUILD_PROTOBUF" false)
+      (cmakeFeature "CMAKE_CXX_STANDARD" "17") # required to enable protobuf
       (cmakeBool "WITH_PROTOBUF" true)
       (cmakeBool "PROTOBUF_UPDATE_FILES" true)
       (cmakeBool "OPENCV_ENABLE_NONFREE" enableUnfree)
