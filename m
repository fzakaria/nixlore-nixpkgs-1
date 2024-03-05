From: "Andrew Marshall" <andrew@johnandrewmarshall.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 03/10] blender: prefer finalAttrs over rec
Date: Tue, 05 Mar 2024 14:22:53 +0000
Message-ID: <293514.patch.98cecd5f7d8d@nixpkgs.nixlore.dev>
In-Reply-To: <293514@nixpkgs.nixlore.dev>
References: <293514@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/293514/commits/98cecd5f7d8dd5ecd49f0bf4777a2a71831ccec7
X-GitHub-Login: amarshall
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/applications/misc/blender/default.nix | 8 ++++----
 1 file changed, 4 insertions(+), 4 deletions(-)

diff --git a/pkgs/applications/misc/blender/default.nix b/pkgs/applications/misc/blender/default.nix
index e689e0a6b506..fec04aaa6dbe 100644
--- a/pkgs/applications/misc/blender/default.nix
+++ b/pkgs/applications/misc/blender/default.nix
@@ -99,12 +99,12 @@ let
   };
 in
 
-stdenv.mkDerivation (finalAttrs: rec {
+stdenv.mkDerivation (finalAttrs: {
   pname = "blender";
   version = "4.0.2";
 
   src = fetchurl {
-    url = "https://download.blender.org/source/${pname}-${version}.tar.xz";
+    url = "https://download.blender.org/source/${finalAttrs.pname}-${finalAttrs.version}.tar.xz";
     hash = "sha256-qqDnKdp1kc+/RXcq92NFl32qp7EaCvNdmPkxPiRgd6M=";
   };
 
@@ -301,7 +301,7 @@ stdenv.mkDerivation (finalAttrs: rec {
       mv $out/Blender.app $out/Applications
     ''
     + ''
-      mv $out/share/blender/${lib.versions.majorMinor version}/python{,-ext}
+      mv $out/share/blender/${lib.versions.majorMinor finalAttrs.version}/python{,-ext}
       buildPythonPath "$pythonPath"
       wrapProgram $blenderExecutable \
         --prefix PATH : $program_PATH \
@@ -332,7 +332,7 @@ stdenv.mkDerivation (finalAttrs: rec {
       };
 
     tests = {
-      render = runCommand "${pname}-test" { } ''
+      render = runCommand "${finalAttrs.pname}-test" { } ''
         set -euo pipefail
 
         export LIBGL_DRIVERS_PATH=${mesa.drivers}/lib/dri
