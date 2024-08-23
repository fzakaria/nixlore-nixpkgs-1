From: "jopejoe1" <johannes@joens.email>
To: nixpkgs@nixlore.dev
Subject: [PATCH 12/19] protonmail-bridge-gui: use cmakeFlags instead of preConfigure
Date: Fri, 23 Aug 2024 20:04:42 +0000
Message-ID: <336854.patch.53f550bbfd8f@nixpkgs.nixlore.dev>
In-Reply-To: <336854@nixpkgs.nixlore.dev>
References: <336854@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/336854/commits/53f550bbfd8f116027c97dc17876cce903fb21f9
X-GitHub-Login: jopejoe1
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

also remove CMAKE_BUILD_TYPE from cmakeFlags
---
 .../pr/protonmail-bridge-gui/package.nix      | 19 ++++++++-----------
 1 file changed, 8 insertions(+), 11 deletions(-)

diff --git a/pkgs/by-name/pr/protonmail-bridge-gui/package.nix b/pkgs/by-name/pr/protonmail-bridge-gui/package.nix
index 2b15e67908d4..3cb289b61426 100644
--- a/pkgs/by-name/pr/protonmail-bridge-gui/package.nix
+++ b/pkgs/by-name/pr/protonmail-bridge-gui/package.nix
@@ -62,17 +62,14 @@ stdenv.mkDerivation (finalAttrs: {
     sed -i "/add_subdirectory(bridge-gui-tester)/d" CMakeLists.txt
   '';
 
-  preConfigure = ''
-    cmakeFlagsArray+=(
-      "-DCMAKE_BUILD_TYPE=Release"
-      "-DBRIDGE_APP_FULL_NAME=Proton Mail Bridge"
-      "-DBRIDGE_VENDOR=Proton AG"
-      "-DBRIDGE_REVISION=${finalAttrs.src.rev}"
-      "-DBRIDGE_TAG=${finalAttrs.version}"
-      "-DBRIDGE_BUILD_ENV=Nix"
-      "-DBRIDGE_APP_VERSION=${finalAttrs.version}"
-    )
-  '';
+  cmakeFlags = [
+    "-DBRIDGE_APP_FULL_NAME=Proton Mail Bridge"
+    "-DBRIDGE_VENDOR=Proton AG"
+    "-DBRIDGE_REVISION=${finalAttrs.src.rev}"
+    "-DBRIDGE_TAG=${finalAttrs.version}"
+    "-DBRIDGE_BUILD_ENV=Nix"
+    "-DBRIDGE_APP_VERSION=${finalAttrs.version}"
+  ];
 
   installPhase = ''
     runHook preInstall
