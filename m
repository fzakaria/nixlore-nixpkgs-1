From: "wxt" <3264117476@qq.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python3Packages.essentials-openapi: fix build
Date: Thu, 14 Nov 2024 19:17:45 +0000
Message-ID: <355976.patch.2f8cde9591cb@nixpkgs.nixlore.dev>
In-Reply-To: <355976@nixpkgs.nixlore.dev>
References: <355976@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/355976/commits/2f8cde9591cb7635584f7d88ece1125353299309
X-GitHub-Login: github-actions
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

(cherry picked from commit 7c3ed1b62e7a3c81a8a84fca648d12bb443fb05e)
---
 .../python-modules/essentials-openapi/default.nix      | 10 +++++++---
 1 file changed, 7 insertions(+), 3 deletions(-)

diff --git a/pkgs/development/python-modules/essentials-openapi/default.nix b/pkgs/development/python-modules/essentials-openapi/default.nix
index b6cc24262073..89eb9eff42e6 100644
--- a/pkgs/development/python-modules/essentials-openapi/default.nix
+++ b/pkgs/development/python-modules/essentials-openapi/default.nix
@@ -53,14 +53,18 @@ buildPythonPackage rec {
     ];
   };
 
+  pythonRelaxDeps = [
+    "markupsafe"
+  ];
+
   pythonImportsCheck = [ "openapidocs" ];
 
-  meta = with lib; {
+  meta = {
     homepage = "https://github.com/Neoteroi/essentials-openapi";
     description = "Functions to handle OpenAPI Documentation";
     changelog = "https://github.com/Neoteroi/essentials-openapi/releases/v${version}";
-    license = licenses.mit;
-    maintainers = with maintainers; [
+    license = lib.licenses.mit;
+    maintainers = with lib.maintainers; [
       aldoborrero
       zimbatm
     ];
