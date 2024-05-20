From: "Otavio Salvador" <otavio@ossystems.com.br>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] mcuboot-imgtool: 2.0.0 -> 2.1.0
Date: Mon, 20 May 2024 18:32:48 +0000
Message-ID: <313200.patch.8c6e3d917538@nixpkgs.nixlore.dev>
In-Reply-To: <313200@nixpkgs.nixlore.dev>
References: <313200@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/313200/commits/8c6e3d917538552b94ca5e55af8f513e1b657702
X-GitHub-Login: otavio
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This also adds pyyaml as dependency. Thanks @NickCao for reporting.

Signed-off-by: Otavio Salvador <otavio@ossystems.com.br>
---
 pkgs/by-name/mc/mcuboot-imgtool/package.nix | 5 +++--
 1 file changed, 3 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/mc/mcuboot-imgtool/package.nix b/pkgs/by-name/mc/mcuboot-imgtool/package.nix
index 2eae400e2d7b..50ff8f884f9b 100644
--- a/pkgs/by-name/mc/mcuboot-imgtool/package.nix
+++ b/pkgs/by-name/mc/mcuboot-imgtool/package.nix
@@ -6,13 +6,13 @@
 
 python3Packages.buildPythonApplication rec {
   pname = "mcuboot-imgtool";
-  version = "2.0.0";
+  version = "2.1.0";
   pyproject = true;
 
   src = fetchPypi {
     inherit version;
     pname = "imgtool";
-    hash = "sha256-elQSVeae7B8Sqjjc4fHU/iDYISZ3xoqbbsY0ypGgZhI=";
+    hash = "sha256-T3+831PETqqmImUEUQzLUvfvAMmXUDz5STSzMMlge2A=";
   };
 
   passthru.updateScript = nix-update-script { };
@@ -26,6 +26,7 @@ python3Packages.buildPythonApplication rec {
     click
     cryptography
     intelhex
+    pyyaml
   ];
 
   meta = with lib; {
