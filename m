From: "jopejoe1" <johannes@joens.email>
To: nixpkgs@nixlore.dev
Subject: [PATCH 4/4] python3Packages.bablefont: fix building
Date: Fri, 26 Jul 2024 06:26:57 +0000
Message-ID: <330084.patch.1c6d14cc7238@nixpkgs.nixlore.dev>
In-Reply-To: <330084@nixpkgs.nixlore.dev>
References: <330084@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/330084/commits/1c6d14cc7238517637b035286d34317504b02f14
X-GitHub-Login: jopejoe1
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/babelfont/default.nix | 11 +++++++++++
 1 file changed, 11 insertions(+)

diff --git a/pkgs/development/python-modules/babelfont/default.nix b/pkgs/development/python-modules/babelfont/default.nix
index afc75992a9a5..cc64639537e1 100644
--- a/pkgs/development/python-modules/babelfont/default.nix
+++ b/pkgs/development/python-modules/babelfont/default.nix
@@ -13,6 +13,7 @@
   setuptools,
   setuptools-scm,
   ufolib2,
+  vfblib,
 }:
 
 buildPythonPackage rec {
@@ -41,6 +42,7 @@ buildPythonPackage rec {
     openstep-plist
     orjson
     ufolib2
+    vfblib
   ];
 
   nativeCheckInputs = [
@@ -48,6 +50,15 @@ buildPythonPackage rec {
     pytestCheckHook
   ];
 
+  # Want non exsiting test data
+  disabledTests = [
+    "test_rename"
+    "test_rename_nested"
+    "test_rename_contextual"
+  ];
+
+  disabledTestPaths = [ "tests/test_glyphs3_roundtrip.py" ];
+
   meta = with lib; {
     description = "Python library to load, examine, and save fonts in a variety of formats";
     mainProgram = "babelfont";
