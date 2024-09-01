From: =?utf-8?q?Robert_Sch=C3=BCtz?= <mail@dotlambda.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 27/49] python312Packages.lmcloud: fix repo and version
Date: Sun, 01 Sep 2024 02:37:18 +0000
Message-ID: <338722.patch.cbe5bb299ba2@nixpkgs.nixlore.dev>
In-Reply-To: <338722@nixpkgs.nixlore.dev>
References: <338722@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/338722/commits/cbe5bb299ba2bfd7388df1304fa0d4a211e58eb5
X-GitHub-Login: dotlambda
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/lmcloud/default.nix | 10 +++++-----
 1 file changed, 5 insertions(+), 5 deletions(-)

diff --git a/pkgs/development/python-modules/lmcloud/default.nix b/pkgs/development/python-modules/lmcloud/default.nix
index ab53d7055377..fdf84c20bab3 100644
--- a/pkgs/development/python-modules/lmcloud/default.nix
+++ b/pkgs/development/python-modules/lmcloud/default.nix
@@ -12,15 +12,15 @@
 
 buildPythonPackage rec {
   pname = "lmcloud";
-  version = ".1.2.2";
+  version = "1.2.2";
   pyproject = true;
 
   disabled = pythonOlder "3.11";
 
   src = fetchFromGitHub {
     owner = "zweckj";
-    repo = "lmcloud";
-    rev = "refs/tags/v${version}";
+    repo = "pylamarzocco";
+    rev = "refs/tags/v.${version}";
     hash = "sha256-uYd52T9dAvFP6in1fHiCXFVUdbRXDE7crjfelbasW4Q=";
   };
 
@@ -40,8 +40,8 @@ buildPythonPackage rec {
 
   meta = with lib; {
     description = "Library to interface with La Marzocco's cloud";
-    homepage = "https://github.com/zweckj/lmcloud";
-    changelog = "https://github.com/zweckj/lmcloud/releases/tag/v${version}";
+    homepage = "https://github.com/zweckj/pylamarzocco";
+    changelog = "https://github.com/zweckj/pylamarzocco/releases/tag/v.${version}";
     license = licenses.mit;
     maintainers = with maintainers; [ fab ];
   };
