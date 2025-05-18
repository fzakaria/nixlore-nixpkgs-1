From: "Martin Joerg" <martin.joerg@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] kazam: unstable-2021-06-22 -> 1.5.5-unstable-2025-01-02
Date: Sun, 18 May 2025 14:24:59 +0000
Message-ID: <408412.patch.4db19edbcc67@nixpkgs.nixlore.dev>
In-Reply-To: <408412@nixpkgs.nixlore.dev>
References: <408412@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/408412/commits/4db19edbcc679222b124e13283174d3e02003c01
X-GitHub-Login: mjoerg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

https://github.com/niknah/kazam/compare/13f6ce124e5234348f56358b9134a87121f3438c...b6c1bddc9ac93aad50476f2c87fec9f0cf204f2a
---
 pkgs/by-name/ka/kazam/package.nix | 18 ++++++++++--------
 1 file changed, 10 insertions(+), 8 deletions(-)

diff --git a/pkgs/by-name/ka/kazam/package.nix b/pkgs/by-name/ka/kazam/package.nix
index 4936d8305a91..46263afb0a8e 100644
--- a/pkgs/by-name/ka/kazam/package.nix
+++ b/pkgs/by-name/ka/kazam/package.nix
@@ -16,16 +16,16 @@
   libgudev,
 }:
 
-python3Packages.buildPythonApplication {
+python3Packages.buildPythonApplication rec {
   pname = "kazam";
-  version = "unstable-2021-06-22";
-  format = "pyproject";
+  version = "1.5.5-unstable-2025-01-02";
+  pyproject = true;
 
   src = fetchFromGitHub {
     owner = "niknah";
     repo = "kazam";
-    rev = "13f6ce124e5234348f56358b9134a87121f3438c";
-    sha256 = "1jk6khwgdv3nmagdgp5ivz3156pl0ljhf7b6i4b52w1h5ywsg9ah";
+    rev = "b6c1bddc9ac93aad50476f2c87fec9f0cf204f2a";
+    hash = "sha256-xllpNoKeSXVWZhzlY60ZDnWIKoAW+cd08Tb1413Ldpk=";
   };
 
   nativeBuildInputs = [
@@ -51,6 +51,7 @@ python3Packages.buildPythonApplication {
   ];
 
   dependencies = with python3Packages; [
+    distro
     pygobject3
     pyxdg
     pycairo
@@ -71,11 +72,12 @@ python3Packages.buildPythonApplication {
 
   pythonImportsCheck = [ "kazam" ];
 
-  meta = with lib; {
+  meta = {
     description = "Screencasting program created with design in mind";
     homepage = "https://github.com/niknah/kazam";
-    license = licenses.lgpl3;
-    platforms = platforms.linux;
+    changelog = "https://github.com/niknah/kazam/raw/${src.rev}/NEWS";
+    license = lib.licenses.lgpl3;
+    platforms = lib.platforms.linux;
     maintainers = [ ];
     mainProgram = "kazam";
   };
