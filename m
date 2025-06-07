From: "Mutsuha Asada" <me@momee.mt>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] ocamlPackages.directories: modernized derivation - Rename: ocamlpro -> OCamlPro - Added: meta.changelog - Change: rev -> tag and sha256 -> hash - Fix: minimalOCamlVersion
Date: Sat, 07 Jun 2025 08:13:47 +0000
Message-ID: <414677.patch.1e2ba8a62a25@nixpkgs.nixlore.dev>
In-Reply-To: <414677@nixpkgs.nixlore.dev>
References: <414677@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/414677/commits/1e2ba8a62a25a39bb9c17c9fc557b174c24c29f3
X-GitHub-Login: momeemt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../ocaml-modules/directories/default.nix            | 12 ++++++------
 1 file changed, 6 insertions(+), 6 deletions(-)

diff --git a/pkgs/development/ocaml-modules/directories/default.nix b/pkgs/development/ocaml-modules/directories/default.nix
index 5b3cbb4bef49..158c890aec42 100644
--- a/pkgs/development/ocaml-modules/directories/default.nix
+++ b/pkgs/development/ocaml-modules/directories/default.nix
@@ -8,15 +8,14 @@
 buildDunePackage rec {
   pname = "directories";
   version = "0.6";
-  useDune2 = true;
 
-  minimalOCamlVersion = "4.07";
+  minimalOCamlVersion = "4.14";
 
   src = fetchFromGitHub {
-    owner = "ocamlpro";
+    owner = "OCamlPro";
     repo = pname;
-    rev = version;
-    sha256 = "sha256-c/9ChiSODD1K7YsMj65tjErAwXeWvEQ8BkAcUvsr19c=";
+    tag = version;
+    hash = "sha256-c/9ChiSODD1K7YsMj65tjErAwXeWvEQ8BkAcUvsr19c=";
   };
 
   propagatedBuildInputs = [
@@ -24,7 +23,7 @@ buildDunePackage rec {
   ];
 
   meta = {
-    homepage = "https://github.com/ocamlpro/directories";
+    homepage = "https://github.com/OCamlPro/directories";
     description = "OCaml library that provides configuration, cache and data paths (and more!) following the suitable conventions on Linux, macOS and Windows";
     longDescription = ''
       directories is an OCaml library that provides configuration, cache and
@@ -36,6 +35,7 @@ buildDunePackage rec {
       xdg-user-dirs on Linux, Known Folders on Windows, Standard Directories on
       macOS.
     '';
+    changelog = "https://raw.githubusercontent.com/OCamlPro/directories/refs/tags/${src.tag}/CHANGES.md";
     license = lib.licenses.isc;
     maintainers = with lib.maintainers; [ bcc32 ];
   };
