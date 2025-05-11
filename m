From: "25huizengek1" <50515369+25huizengek1@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python3Packages.pyzstd: 0.16.2 -> 0.17.0
Date: Sun, 11 May 2025 22:35:18 +0000
Message-ID: <406283.patch.269f7b0e85ef@nixpkgs.nixlore.dev>
In-Reply-To: <406283@nixpkgs.nixlore.dev>
References: <406283@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/406283/commits/269f7b0e85ef2ed4be72a520ad0f6356bdb3eba4
X-GitHub-Login: bartoostveen
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../development/python-modules/pyzstd/default.nix | 15 +++++++++++++--
 1 file changed, 13 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/python-modules/pyzstd/default.nix b/pkgs/development/python-modules/pyzstd/default.nix
index df57669e8dcf..fac7f269a108 100644
--- a/pkgs/development/python-modules/pyzstd/default.nix
+++ b/pkgs/development/python-modules/pyzstd/default.nix
@@ -3,19 +3,22 @@
   fetchFromGitHub,
   lib,
   pytestCheckHook,
+  pythonOlder,
   setuptools,
+  typing-extensions,
   zstd-c,
 }:
+
 buildPythonPackage rec {
   pname = "pyzstd";
-  version = "0.16.2";
+  version = "0.17.0";
   pyproject = true;
 
   src = fetchFromGitHub {
     owner = "Rogdham";
     repo = "pyzstd";
     tag = version;
-    hash = "sha256-Az+0m1XUFxExBZK8bcjK54Zt2d5ZlAKRMZRdr7rPcss=";
+    hash = "sha256-PICYdB/xu/q2wjbkF2nziZt8z8PmzJ5eM+Yq0rpLfEU=";
   };
 
   postPatch = ''
@@ -33,6 +36,14 @@ buildPythonPackage rec {
     setuptools
   ];
 
+  dependencies = lib.optionals (pythonOlder "3.13") [
+    typing-extensions
+  ];
+
+  pythonRelaxDeps = [
+    "typing-extensions"
+  ];
+
   buildInputs = [
     zstd-c
   ];
