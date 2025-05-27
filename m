From: "Markus Kowalewski" <markus.kowalewski@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/5] pmix: 5.0.8 -> 6.0.0
Date: Tue, 27 May 2025 12:11:56 +0000
Message-ID: <411370.patch.55ea652670dd@nixpkgs.nixlore.dev>
In-Reply-To: <411370@nixpkgs.nixlore.dev>
References: <411370@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/411370/commits/55ea652670dd7fff654762d9f1e54c465a874f32
X-GitHub-Login: markuskowa
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/pm/pmix/package.nix | 10 ++++++++--
 1 file changed, 8 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/pm/pmix/package.nix b/pkgs/by-name/pm/pmix/package.nix
index c5647b834b25..62647635135c 100644
--- a/pkgs/by-name/pm/pmix/package.nix
+++ b/pkgs/by-name/pm/pmix/package.nix
@@ -6,6 +6,7 @@
   autoconf,
   automake,
   removeReferencesTo,
+  testers,
   libtool,
   python3,
   flex,
@@ -20,13 +21,13 @@
 
 stdenv.mkDerivation (finalAttrs: {
   pname = "pmix";
-  version = "5.0.8";
+  version = "6.0.0";
 
   src = fetchFromGitHub {
     repo = "openpmix";
     owner = "openpmix";
     tag = "v${finalAttrs.version}";
-    hash = "sha256-oYqDFXycNCYv0YK4VbkW5SQWLq+FTJEyY9rvH50nbYI=";
+    hash = "sha256-vnYHReG9LY2VCXUP1XS4P/yiogVKT+1QWwxMR/sSlU0=";
     fetchSubmodules = true;
   };
 
@@ -35,6 +36,8 @@ stdenv.mkDerivation (finalAttrs: {
   postPatch = ''
     patchShebangs ./autogen.pl
     patchShebangs ./config
+    patchShebangs ./contrib
+    patchShebangs ./src/util/convert-help.py
   '';
 
   nativeBuildInputs = [
@@ -101,6 +104,8 @@ stdenv.mkDerivation (finalAttrs: {
 
   enableParallelBuilding = true;
 
+  passthru.tests.pkg-config = testers.testMetaPkgConfig finalAttrs.finalPackage;
+
   meta = {
     description = "Process Management Interface for HPC environments";
     homepage = "https://openpmix.github.io/";
@@ -109,5 +114,6 @@ stdenv.mkDerivation (finalAttrs: {
       markuskowa
       doronbehar
     ];
+    pkgConfigModules = [ "pmix" ];
   };
 })
