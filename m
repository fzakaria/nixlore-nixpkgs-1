From: "Yuchen He" <yuchenhe126@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] gittyup: fix build failure
Date: Tue, 07 Jan 2025 13:43:20 +0000
Message-ID: <371808.patch.cab24b8061bf@nixpkgs.nixlore.dev>
In-Reply-To: <371808@nixpkgs.nixlore.dev>
References: <371808@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/371808/commits/cab24b8061bf2cb46db575872770aebec45d11eb
X-GitHub-Login: Lilacious
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Signed-off-by: Yuchen He <yuchenhe126@gmail.com>
---
 .../version-management/gittyup/default.nix           | 12 +++++-------
 1 file changed, 5 insertions(+), 7 deletions(-)

diff --git a/pkgs/applications/version-management/gittyup/default.nix b/pkgs/applications/version-management/gittyup/default.nix
index aab9b79c0417..f3bae2f410d8 100644
--- a/pkgs/applications/version-management/gittyup/default.nix
+++ b/pkgs/applications/version-management/gittyup/default.nix
@@ -12,9 +12,7 @@
   ninja,
   openssl,
   pkg-config,
-  qtbase,
-  qttools,
-  wrapQtAppsHook,
+  qt5,
 }:
 
 stdenv.mkDerivation rec {
@@ -46,7 +44,7 @@ stdenv.mkDerivation rec {
     cmake
     ninja
     pkg-config
-    wrapQtAppsHook
+    qt5.wrapQtAppsHook
   ];
 
   buildInputs =
@@ -57,8 +55,8 @@ stdenv.mkDerivation rec {
       libssh2
       lua5_4
       openssl
-      qtbase
-      qttools
+      qt5.qtbase
+      qt5.qttools
     ]
     ++ lib.optionals stdenv.hostPlatform.isDarwin (
       with darwin.apple_sdk.frameworks;
@@ -77,7 +75,7 @@ stdenv.mkDerivation rec {
     description = "Graphical Git client designed to help you understand and manage your source code history";
     homepage = "https://murmele.github.io/Gittyup";
     license = with licenses; [ mit ];
-    maintainers = [ ];
+    maintainers = with lib.maintainers; [ lilacious ];
     platforms = platforms.unix;
     broken = stdenv.hostPlatform.isDarwin;
   };
