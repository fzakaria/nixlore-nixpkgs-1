From: "Peter Pentchev" <roam@ringlet.net>
To: nixpkgs@nixlore.dev
Subject: [PATCH 6/6] typedload: refactor the meta definition
Date: Wed, 07 May 2025 19:46:49 +0000
Message-ID: <405037.patch.c82059a33556@nixpkgs.nixlore.dev>
In-Reply-To: <405037@nixpkgs.nixlore.dev>
References: <405037@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/405037/commits/c82059a33556767f0ca1cccb02253984bbc6f076
X-GitHub-Login: ppentchev
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Co-authored-by: Wolfgang Walther <walther@technowledgy.de>
---
 pkgs/development/python-modules/typedload/default.nix | 7 ++++---
 1 file changed, 4 insertions(+), 3 deletions(-)

diff --git a/pkgs/development/python-modules/typedload/default.nix b/pkgs/development/python-modules/typedload/default.nix
index b2d0f81059bd..c9b967369520 100644
--- a/pkgs/development/python-modules/typedload/default.nix
+++ b/pkgs/development/python-modules/typedload/default.nix
@@ -36,10 +36,11 @@ buildPythonPackage rec {
 
   pythonImportsCheck = [ "typedload" ];
 
-  meta = with lib; {
+  meta = {
     homepage = "https://ltworf.github.io/typedload/";
+    changelog = "https://ltworf.codeberg.page/typedload/CHANGELOG.html";
     description = "Load and dump json-like data into typed data structures";
-    license = licenses.gpl3;
-    maintainers = with maintainers; [ ppentchev ];
+    license = lib.licenses.gpl3;
+    maintainers = with lib.maintainers; [ ppentchev ];
   };
 }
