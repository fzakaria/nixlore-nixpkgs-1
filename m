From: =?utf-8?q?Ga=C3=ABl_James?= <gaeljames@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python12Packages.textual-image: enable tests
Date: Sun, 13 Apr 2025 23:00:56 +0000
Message-ID: <398460.patch.7688f425bab8@nixpkgs.nixlore.dev>
In-Reply-To: <398460@nixpkgs.nixlore.dev>
References: <398460@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/398460/commits/7688f425bab8bd99b91dbaf9afae5b6f88a89f39
X-GitHub-Login: gaelj
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/textual-image/default.nix | 4 +++-
 1 file changed, 3 insertions(+), 1 deletion(-)

diff --git a/pkgs/development/python-modules/textual-image/default.nix b/pkgs/development/python-modules/textual-image/default.nix
index 9449d2295752..90e866c8ad0c 100644
--- a/pkgs/development/python-modules/textual-image/default.nix
+++ b/pkgs/development/python-modules/textual-image/default.nix
@@ -9,6 +9,7 @@
   # tests
   pillow,
   pytestCheckHook,
+  syrupy,
 
   setuptools,
 }:
@@ -34,11 +35,12 @@ buildPythonPackage rec {
 
   nativeCheckInputs = [
     pytestCheckHook
+    syrupy
   ];
 
   pythonImportsCheck = [ "textual_image" ];
 
-  doCheck = false; # tests require [syrupy](https://github.com/syrupy-project/syrupy)
+  doCheck = true;
 
   meta = {
     description = "Render images in the terminal with Textual and rich";
