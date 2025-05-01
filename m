From: "Tristan Ross" <tristan.ross@midstall.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] bolt-launcher: fix building on aarch64-linux
Date: Thu, 01 May 2025 17:45:04 +0000
Message-ID: <403372.patch.c5ed48c8fabe@nixpkgs.nixlore.dev>
In-Reply-To: <403372@nixpkgs.nixlore.dev>
References: <403372@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/403372/commits/c5ed48c8fabe5763c0e5c52713fc9991d083b380
X-GitHub-Login: RossComputerGuy
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/bo/bolt-launcher/package.nix | 14 +++++++++-----
 1 file changed, 9 insertions(+), 5 deletions(-)

diff --git a/pkgs/by-name/bo/bolt-launcher/package.nix b/pkgs/by-name/bo/bolt-launcher/package.nix
index b5d4a1dc11e0..6c6466acc1aa 100644
--- a/pkgs/by-name/bo/bolt-launcher/package.nix
+++ b/pkgs/by-name/bo/bolt-launcher/package.nix
@@ -65,11 +65,15 @@ let
       jdk17
     ];
 
-    cmakeFlags = [
-      "-D CMAKE_BUILD_TYPE=Release"
-      "-D BOLT_LUAJIT_INCLUDE_DIR=${luajit}/include"
-      "-G Ninja"
-    ];
+    cmakeFlags =
+      [
+        "-D CMAKE_BUILD_TYPE=Release"
+        "-D BOLT_LUAJIT_INCLUDE_DIR=${luajit}/include"
+        "-G Ninja"
+      ]
+      ++ lib.optionals (stdenv.hostPlatform.isAarch64) [
+        (lib.cmakeFeature "PROJECT_ARCH" "arm64")
+      ];
 
     preConfigure = ''
       mkdir -p cef
