From: "Yarny0" <41838844+Yarny0@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/3] cups-pdf-to-pdf: resolve `with lib;` in `meta`
Date: Wed, 05 Mar 2025 19:18:38 +0000
Message-ID: <387364.patch.ce5e427987eb@nixpkgs.nixlore.dev>
In-Reply-To: <387364@nixpkgs.nixlore.dev>
References: <387364@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/387364/commits/ce5e427987ebc851f31c149d5a293064f7273c9b
X-GitHub-Login: Yarny0
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

https://github.com/NixOS/nixpkgs/issues/371862
---
 pkgs/by-name/cu/cups-pdf-to-pdf/package.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/by-name/cu/cups-pdf-to-pdf/package.nix b/pkgs/by-name/cu/cups-pdf-to-pdf/package.nix
index ffcc45ecd974..2df2785e28d2 100644
--- a/pkgs/by-name/cu/cups-pdf-to-pdf/package.nix
+++ b/pkgs/by-name/cu/cups-pdf-to-pdf/package.nix
@@ -45,11 +45,11 @@ stdenv.mkDerivation {
 
   passthru.tests.vmtest = nixosTests.cups-pdf;
 
-  meta = with lib; {
+  meta = {
     description = "CUPS backend that turns print jobs into searchable PDF files";
     homepage = "https://github.com/alexivkin/CUPS-PDF-to-PDF";
-    license = licenses.gpl2Only;
-    maintainers = [ maintainers.yarny ];
+    license = lib.licenses.gpl2Only;
+    maintainers = [ lib.maintainers.yarny ];
     longDescription = ''
       cups-pdf is a CUPS backend that generates a PDF file for each print job and puts this file
       into a folder on the local machine such that the print job's owner can access the file.
