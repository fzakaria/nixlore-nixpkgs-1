From: =?utf-8?q?Robert_Sch=C3=BCtz?= <nix@dotlambda.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 100/100] python313Packages.propcache: 0.2.1 -> 0.3.0 (#386465)
Date: Fri, 07 Mar 2025 09:58:53 +0000
Message-ID: <387840.patch.87aa21828d22@nixpkgs.nixlore.dev>
In-Reply-To: <387840@nixpkgs.nixlore.dev>
References: <387840@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/387840/commits/87aa21828d2294904d202f9eeac22a2fa75d7ad7
X-GitHub-Login: GaetanLepage
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Diff: https://github.com/aio-libs/propcache/compare/refs/tags/v0.2.1...v0.3.0

Changelog: https://github.com/aio-libs/propcache/blob/refs/tags/v0.3.0/CHANGES.rst
---
 pkgs/development/python-modules/propcache/default.nix | 11 ++++++++---
 1 file changed, 8 insertions(+), 3 deletions(-)

diff --git a/pkgs/development/python-modules/propcache/default.nix b/pkgs/development/python-modules/propcache/default.nix
index 00a03b737ed4..6c3d35544bec 100644
--- a/pkgs/development/python-modules/propcache/default.nix
+++ b/pkgs/development/python-modules/propcache/default.nix
@@ -14,7 +14,7 @@
 
 buildPythonPackage rec {
   pname = "propcache";
-  version = "0.2.1";
+  version = "0.3.0";
   pyproject = true;
 
   disabled = pythonOlder "3.11";
@@ -23,9 +23,14 @@ buildPythonPackage rec {
     owner = "aio-libs";
     repo = "propcache";
     tag = "v${version}";
-    hash = "sha256-j2PjSaOx0IKijoMjhtYVNrpqEwRjVFsON5OU/Fv5idc=";
+    hash = "sha256-3jsQnRkXBB7/6xY44kv7JuAXz/P8oxUg8Hyg1O5w2Cg=";
   };
 
+  postPatch = ''
+    substituteInPlace packaging/pep517_backend/_backend.py \
+      --replace "Cython ~= 3.0.12" Cython
+  '';
+
   build-system = [
     cython
     expandvars
@@ -44,7 +49,7 @@ buildPythonPackage rec {
   meta = {
     description = "Fast property caching";
     homepage = "https://github.com/aio-libs/propcache";
-    changelog = "https://github.com/aio-libs/propcache/blob/${src.rev}/CHANGES.rst";
+    changelog = "https://github.com/aio-libs/propcache/blob/${src.tag}/CHANGES.rst";
     license = lib.licenses.asl20;
     maintainers = with lib.maintainers; [ fab ];
   };
