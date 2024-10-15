From: "Emily" <vcs@emily.moe>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/4] python3{11,12}Packages.nose2pytest: add pytest dependency
Date: Tue, 15 Oct 2024 06:50:29 +0000
Message-ID: <348699.patch.428d7f7a68b0@nixpkgs.nixlore.dev>
In-Reply-To: <348699@nixpkgs.nixlore.dev>
References: <348699@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/348699/commits/428d7f7a68b0ef8d0c7b318712e269aabc06b4df
X-GitHub-Login: emilazy
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/nose2pytest/default.nix | 6 +++++-
 1 file changed, 5 insertions(+), 1 deletion(-)

diff --git a/pkgs/development/python-modules/nose2pytest/default.nix b/pkgs/development/python-modules/nose2pytest/default.nix
index a1aaa748db0b..b7a765f696f3 100644
--- a/pkgs/development/python-modules/nose2pytest/default.nix
+++ b/pkgs/development/python-modules/nose2pytest/default.nix
@@ -5,6 +5,7 @@
   fetchpatch2,
   setuptools,
   fissix,
+  pytest,
   pytestCheckHook,
   nose,
 }:
@@ -37,7 +38,10 @@ buildPythonPackage {
 
   build-system = [ setuptools ];
 
-  dependencies = [ fissix ];
+  dependencies = [
+    fissix
+    pytest
+  ];
 
   nativeCheckInputs = [
     pytestCheckHook
