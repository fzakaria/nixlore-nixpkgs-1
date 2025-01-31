From: "Ihar Hrachyshka" <ihar.hrachyshka@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/3] pdfium-binaries: add python3Packages.pypdfium2 to passthru.tests
Date: Fri, 31 Jan 2025 01:50:38 +0000
Message-ID: <378177.patch.138706cd3a86@nixpkgs.nixlore.dev>
In-Reply-To: <378177@nixpkgs.nixlore.dev>
References: <378177@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/378177/commits/138706cd3a860b1fed1fec5e41b31e26a70d3535
X-GitHub-Login: booxter
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This is to make sure pypdfium2 build is not broken on version update.

Signed-off-by: Ihar Hrachyshka <ihar.hrachyshka@gmail.com>
---
 pkgs/by-name/pd/pdfium-binaries/package.nix | 8 +++++++-
 1 file changed, 7 insertions(+), 1 deletion(-)

diff --git a/pkgs/by-name/pd/pdfium-binaries/package.nix b/pkgs/by-name/pd/pdfium-binaries/package.nix
index 4ae0b7cac35b..95202c7ff11b 100644
--- a/pkgs/by-name/pd/pdfium-binaries/package.nix
+++ b/pkgs/by-name/pd/pdfium-binaries/package.nix
@@ -2,6 +2,7 @@
   lib,
   fetchzip,
   stdenv,
+  python3Packages,
 }:
 let
   version = "6968";
@@ -41,7 +42,12 @@ stdenv.mkDerivation {
     runHook postInstall
   '';
 
-  passthru.updateScript = ./update.sh;
+  passthru = {
+    updateScript = ./update.sh;
+    tests = {
+      inherit (python3Packages) pypdfium2;
+    };
+  };
 
   meta = {
     description = "Binary distribution of PDFium";
