From: "Gaetan Lepage" <gaetan@glepage.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python312Packages.annoy: cleanup & mark as broken on darwin
Date: Mon, 17 Feb 2025 16:55:55 +0000
Message-ID: <382871.patch.1cc293deea81@nixpkgs.nixlore.dev>
In-Reply-To: <382871@nixpkgs.nixlore.dev>
References: <382871@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/382871/commits/1cc293deea81e214d75d733c421ca296ebfa0b07
X-GitHub-Login: GaetanLepage
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../python-modules/annoy/default.nix          | 21 ++++++++++++-------
 1 file changed, 14 insertions(+), 7 deletions(-)

diff --git a/pkgs/development/python-modules/annoy/default.nix b/pkgs/development/python-modules/annoy/default.nix
index 2a3175eaf890..9e9b16baf70e 100644
--- a/pkgs/development/python-modules/annoy/default.nix
+++ b/pkgs/development/python-modules/annoy/default.nix
@@ -2,11 +2,16 @@
   lib,
   buildPythonPackage,
   fetchFromGitHub,
+
+  # build-system
+  setuptools,
+
+  # nativeBuildInputs
   h5py,
+
+  # tests
   numpy,
   pytestCheckHook,
-  pythonOlder,
-  setuptools,
 }:
 
 buildPythonPackage rec {
@@ -14,8 +19,6 @@ buildPythonPackage rec {
   version = "1.17.3";
   pyproject = true;
 
-  disabled = pythonOlder "3.7";
-
   src = fetchFromGitHub {
     owner = "spotify";
     repo = "annoy";
@@ -48,11 +51,15 @@ buildPythonPackage rec {
 
   pythonImportsCheck = [ "annoy" ];
 
-  meta = with lib; {
+  meta = {
     description = "Approximate Nearest Neighbors in C++/Python optimized for memory usage and loading/saving to disk";
     homepage = "https://github.com/spotify/annoy";
     changelog = "https://github.com/spotify/annoy/releases/tag/v${version}";
-    license = licenses.asl20;
-    maintainers = with maintainers; [ timokau ];
+    license = lib.licenses.asl20;
+    maintainers = with lib.maintainers; [ timokau ];
+    badPlatforms = [
+      # Several tests fail with AssertionError
+      lib.systems.inspect.patterns.isDarwin
+    ];
   };
 }
