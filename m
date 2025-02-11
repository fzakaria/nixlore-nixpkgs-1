From: "Vinicius" <ext.vinicius.nunes@farfetch.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] mockoon: 6.1.0 > 9.1.0
Date: Tue, 11 Feb 2025 14:49:06 +0000
Message-ID: <381182.patch.2c99f4565fcd@nixpkgs.nixlore.dev>
In-Reply-To: <381182@nixpkgs.nixlore.dev>
References: <381182@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/381182/commits/2c99f4565fcd5db203b21989e76a4217882b9118
X-GitHub-Login: leleuvilela
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/mo/mockoon/package.nix | 12 +++++++++---
 1 file changed, 9 insertions(+), 3 deletions(-)

diff --git a/pkgs/by-name/mo/mockoon/package.nix b/pkgs/by-name/mo/mockoon/package.nix
index f0e276c0cc5f..4c2e7ef755a2 100644
--- a/pkgs/by-name/mo/mockoon/package.nix
+++ b/pkgs/by-name/mo/mockoon/package.nix
@@ -6,11 +6,11 @@
 
 let
   pname = "mockoon";
-  version = "6.1.0";
+  version = "9.1.0";
 
   src = fetchurl {
-    url = "https://github.com/mockoon/mockoon/releases/download/v${version}/mockoon-${version}.AppImage";
-    hash = "sha256-harZU3TTIzfJoY/jAQI0dm7YSOr24Y9xk9L5ZaBLdD8=";
+    url = "https://github.com/mockoon/mockoon/releases/download/v${version}/mockoon-${version}.x86_64.AppImage";
+    hash = "sha256-54E8o8m192yVuuLu3n4I9KRsC5h1UYBZ/1m0n5vGSdY=";
   };
 
   appimageContents = appimageTools.extractType2 {
@@ -31,10 +31,16 @@ appimageTools.wrapType2 {
 
   meta = with lib; {
     description = "Easiest and quickest way to run mock APIs locally";
+    longDescription = ''
+      Mockoon is the easiest and quickest way to run mock APIs locally.
+      No remote deployment, no account required, free and open-source.
+    '';
     sourceProvenance = with sourceTypes; [ binaryNativeCode ];
     homepage = "https://mockoon.com";
+    changelog = "https://github.com/mockoon/mockoon/releases/tag/v${version}";
     license = licenses.mit;
     maintainers = with maintainers; [ dit7ya ];
     mainProgram = "mockoon";
+    platforms = [ "x86_64-linux" ];
   };
 }
