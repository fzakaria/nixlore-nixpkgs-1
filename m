From: "FliegendeWurst" <arne.keller@posteo.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python313Packages.gpgme: fix build
Date: Sun, 05 Jan 2025 17:08:51 +0000
Message-ID: <371188.patch.77b2788d0a2a@nixpkgs.nixlore.dev>
In-Reply-To: <371188@nixpkgs.nixlore.dev>
References: <371188@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/371188/commits/77b2788d0a2a8e89a858c4c5437f828d6917dde0
X-GitHub-Login: FliegendeWurst
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/gpgme/default.nix | 5 ++++-
 1 file changed, 4 insertions(+), 1 deletion(-)

diff --git a/pkgs/development/python-modules/gpgme/default.nix b/pkgs/development/python-modules/gpgme/default.nix
index 18604bf1d535..d2ede05b7fc2 100644
--- a/pkgs/development/python-modules/gpgme/default.nix
+++ b/pkgs/development/python-modules/gpgme/default.nix
@@ -1,4 +1,5 @@
 {
+  autoreconfHook,
   buildPythonPackage,
   gpgme,
   lib,
@@ -17,7 +18,8 @@ buildPythonPackage {
 
   postPatch = ''
     substituteInPlace lang/python/setup.py.in \
-      --replace-fail "gpgme_h = '''" "gpgme_h = '${lib.getDev gpgme}/include/gpgme.h'"
+      --replace-fail "gpgme_h = '''" "gpgme_h = '${lib.getDev gpgme}/include/gpgme.h'" \
+      --replace-fail "@VERSION@" "${gpgme.version}"
   '';
 
   configureFlags = gpgme.configureFlags ++ [
@@ -35,6 +37,7 @@ buildPythonPackage {
   build-system = [ setuptools ];
 
   nativeBuildInputs = [
+    autoreconfHook
     swig
   ];
 
