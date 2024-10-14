From: "Tomo" <tomodachi94@protonmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 5/8] synology-drive-client: use stdenv.mkDerivation
Date: Mon, 14 Oct 2024 17:14:19 +0000
Message-ID: <348577.patch.989f10b02d3d@nixpkgs.nixlore.dev>
In-Reply-To: <348577@nixpkgs.nixlore.dev>
References: <348577@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/348577/commits/989f10b02d3d96f649802be47a048cb7e7ec4ae5
X-GitHub-Login: tomodachi94
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Part of #180841
---
 .../applications/networking/synology-drive-client/default.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/applications/networking/synology-drive-client/default.nix b/pkgs/applications/networking/synology-drive-client/default.nix
index fb930edd1447..69f7b4d153c5 100644
--- a/pkgs/applications/networking/synology-drive-client/default.nix
+++ b/pkgs/applications/networking/synology-drive-client/default.nix
@@ -25,7 +25,7 @@ let
     update-source-version synology-drive-client "$version"
   '';
 
-  linux = qt5.mkDerivation {
+  linux = stdenv.mkDerivation {
     inherit pname version meta passthru;
 
     src = fetchurl {
@@ -33,7 +33,7 @@ let
       sha256 = "sha256-VeS5bPcMM4JDCSH5GXkl4OgQjrPKaNDh5PfX28/zqaU=";
     };
 
-    nativeBuildInputs = [ autoPatchelfHook dpkg ];
+    nativeBuildInputs = [ qt5.wrapQtAppsHook autoPatchelfHook dpkg ];
 
     buildInputs = [ glibc gtk3 pango libxcb ];
 
