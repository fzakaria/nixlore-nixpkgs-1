From: "Kat Inskip" <kat@inskip.me>
To: nixpkgs@nixlore.dev
Subject: [PATCH 18/19] python3Packages.cppyy-backend: Remove with lib
Date: Tue, 28 Jan 2025 10:32:45 +0000
Message-ID: <377524.patch.819a7ad50cd7@nixpkgs.nixlore.dev>
In-Reply-To: <377524@nixpkgs.nixlore.dev>
References: <377524@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/377524/commits/819a7ad50cd7519a0b729b1f3308049d2682ed40
X-GitHub-Login: kittywitch
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/cppyy-backend/default.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/development/python-modules/cppyy-backend/default.nix b/pkgs/development/python-modules/cppyy-backend/default.nix
index db98c787d892..a56ef2cbef4d 100644
--- a/pkgs/development/python-modules/cppyy-backend/default.nix
+++ b/pkgs/development/python-modules/cppyy-backend/default.nix
@@ -53,10 +53,10 @@ buildPythonPackage rec {
 
   pythonImportsCheck = [ "cppyy_backend" ];
 
-  meta = with lib; {
+  meta = {
     homepage = "https://github.com/wlav/cppyy-backend/blob/master/clingwrapper/";
     description = "C/C++ wrapper for Cling";
-    license = licenses.bsd3Lbnl;
-    maintainers = with maintainers; [ kittywitch ];
+    license = lib.licenses.bsd3Lbnl;
+    maintainers = with lib.maintainers; [ kittywitch ];
   };
 }
