From: "rewine" <luhongxu@deepin.org>
To: nixpkgs@nixlore.dev
Subject: [PATCH 43/49] deepin.dde-launchpad: 0.6.10 -> 0.7.0
Date: Sat, 11 May 2024 08:30:44 +0000
Message-ID: <310778.patch.9cf457ffe766@nixpkgs.nixlore.dev>
In-Reply-To: <310778@nixpkgs.nixlore.dev>
References: <310778@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/310778/commits/9cf457ffe76669b7befd95004e5b49a0132ac5a9
X-GitHub-Login: wineee
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/desktops/deepin/core/dde-launchpad/default.nix | 13 +++++++------
 1 file changed, 7 insertions(+), 6 deletions(-)

diff --git a/pkgs/desktops/deepin/core/dde-launchpad/default.nix b/pkgs/desktops/deepin/core/dde-launchpad/default.nix
index d018eac33c83..19f3210e99e6 100644
--- a/pkgs/desktops/deepin/core/dde-launchpad/default.nix
+++ b/pkgs/desktops/deepin/core/dde-launchpad/default.nix
@@ -4,21 +4,21 @@
 , cmake
 , pkg-config
 , qt6Packages
+, qt6integration
+, qt6platform-plugins
 , dtk6declarative
-, appstream-qt
-, kitemmodels
 , dde-shell
 }:
 
 stdenv.mkDerivation rec {
   pname = "dde-launchpad";
-  version = "0.6.10";
+  version = "0.7.0";
 
   src = fetchFromGitHub {
     owner = "linuxdeepin";
     repo = pname;
     rev = version;
-    hash = "sha256-MVSWcUqbZDloKKfly+E7HLObpJlj0Oq8G8pP5Lkpriw=";
+    hash = "sha256-nT89cUx7Bxf+d+fgqvXZ9U0i/qf1oP2alUB90UXpNcM=";
   };
 
   nativeBuildInputs = [
@@ -29,10 +29,11 @@ stdenv.mkDerivation rec {
   ];
 
   buildInputs = [
+    qt6integration
+    qt6platform-plugins
     dtk6declarative
     dde-shell
-    #kitemmodels
-  ] ++ (with qt6Packages ; [
+  ] ++ (with qt6Packages; [
     qtbase
     qtsvg
     qtwayland
