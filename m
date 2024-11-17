From: "dansbandit" <4530687+dansbandit@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] pdftitle: 0.15 -> 0.16
Date: Sun, 17 Nov 2024 19:17:00 +0000
Message-ID: <356785.patch.e7138f8854ca@nixpkgs.nixlore.dev>
In-Reply-To: <356785@nixpkgs.nixlore.dev>
References: <356785@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/356785/commits/e7138f8854ca54985288af414022cf15dbabb0f2
X-GitHub-Login: dansbandit
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/pd/pdftitle/package.nix | 15 ++++++---------
 1 file changed, 6 insertions(+), 9 deletions(-)

diff --git a/pkgs/by-name/pd/pdftitle/package.nix b/pkgs/by-name/pd/pdftitle/package.nix
index 10504f4ad0e4..7445a22b76c8 100644
--- a/pkgs/by-name/pd/pdftitle/package.nix
+++ b/pkgs/by-name/pd/pdftitle/package.nix
@@ -2,34 +2,31 @@
   lib,
   fetchFromGitHub,
   python3Packages,
-  pdfminer
+  pdfminer,
 }:
 
 python3Packages.buildPythonApplication rec {
   pname = "pdftitle";
-  version = "0.15";
+  version = "0.16";
   pyproject = true;
 
   src = fetchFromGitHub {
     owner = "metebalci";
     repo = "pdftitle";
     rev = "v${version}";
-    hash = "sha256-IEctzvNHlGYUMl3jfTVNinmfMviVQ9q15OZtRN1mhZc=";
+    hash = "sha256-s5OrZQogFJEKbaGoPHti7UcpqXhxrtIAC2Hd+clDbD4=";
   };
 
-  build-system = with python3Packages; [
-    setuptools
-  ];
+  build-system = with python3Packages; [ setuptools ];
 
-  dependencies = with python3Packages; [
-    pdfminer
-  ];
+  dependencies = with python3Packages; [ pdfminer ];
 
   pythonImportsCheck = [ "pdftitle" ];
 
   meta = {
     description = "Utility to extract the title from a PDF file";
     homepage = "https://github.com/metebalci/pdftitle";
+    changelog = "https://github.com/metebalci/pdftitle/blob/v${version}/CHANGELOG.md";
     license = lib.licenses.gpl3Only;
     maintainers = with lib.maintainers; [ dansbandit ];
     mainProgram = "pdftitle";
