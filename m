From: "qbisi" <qbisicwate@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 09/13] f3d: install default configuration files
Date: Sat, 17 May 2025 12:10:18 +0000
Message-ID: <407910.patch.a67b766d7964@nixpkgs.nixlore.dev>
In-Reply-To: <407910@nixpkgs.nixlore.dev>
References: <407910@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/407910/commits/a67b766d7964ac02995cf9ae18ef598bc52cc7d2
X-GitHub-Login: qbisi
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/f3/f3d/package.nix | 6 ++++++
 1 file changed, 6 insertions(+)

diff --git a/pkgs/by-name/f3/f3d/package.nix b/pkgs/by-name/f3/f3d/package.nix
index 90da61abde9c..ce8a09f4df09 100644
--- a/pkgs/by-name/f3/f3d/package.nix
+++ b/pkgs/by-name/f3/f3d/package.nix
@@ -84,6 +84,7 @@ stdenv.mkDerivation rec {
       "-DF3D_MODULE_EXTERNAL_RENDERING=ON"
       "-DF3D_PLUGIN_BUILD_ASSIMP=ON"
       "-DF3D_PLUGIN_BUILD_OCCT=ON"
+      "-DF3D_LINUX_INSTALL_DEFAULT_CONFIGURATION_FILE_IN_PREFIX=ON"
     ]
     ++ lib.optionals withManual [
       "-DF3D_LINUX_GENERATE_MAN=ON"
@@ -95,6 +96,11 @@ stdenv.mkDerivation rec {
       "-DF3D_PLUGIN_BUILD_USD=ON"
     ];
 
+  # Install default configuration files, config and thumbnail.
+  postInstall = ''
+    cmake --install . --component configuration
+  '';
+
   meta = with lib; {
     description = "Fast and minimalist 3D viewer using VTK";
     homepage = "https://f3d-app.github.io/f3d";
