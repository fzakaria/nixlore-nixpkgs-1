From: "Lucas Bergman" <lucas@bergmans.us>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] moneydance: 2024.1_5118 -> 2024.4_5253
Date: Tue, 08 Apr 2025 13:55:17 +0000
Message-ID: <397100.patch.e02b0507c55d@nixpkgs.nixlore.dev>
In-Reply-To: <397100@nixpkgs.nixlore.dev>
References: <397100@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/397100/commits/e02b0507c55d554e84c556be55017221a29072d3
X-GitHub-Login: lucasbergman
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

https://infinitekind.com/stabledl/2024.4.5253/changelog-stable.txt
---
 pkgs/by-name/mo/moneydance/package.nix | 12 ++++++++----
 1 file changed, 8 insertions(+), 4 deletions(-)

diff --git a/pkgs/by-name/mo/moneydance/package.nix b/pkgs/by-name/mo/moneydance/package.nix
index f487e1306f07..f08eda658829 100644
--- a/pkgs/by-name/mo/moneydance/package.nix
+++ b/pkgs/by-name/mo/moneydance/package.nix
@@ -15,11 +15,13 @@ let
 in
 stdenv.mkDerivation (finalAttrs: {
   pname = "moneydance";
-  version = "2024.1_5118";
+  version = "2024.4_5253";
 
   src = fetchzip {
-    url = "https://infinitekind.com/stabledl/2024_5118/moneydance-linux.tar.gz";
-    hash = "sha256-wwSb3CuhuXB4I9jq+TpLPbd1k9UzqQbAaZkGKgi+nns=";
+    url = "https://infinitekind.com/stabledl/${
+      lib.replaceStrings [ "_" ] [ "." ] finalAttrs.version
+    }/moneydance-linux.tar.gz";
+    hash = "sha256-xOdkuaN17ss9tTSXgU//s6cBm2jGEgP9eTtvW0k3VWQ=";
   };
 
   # We must use wrapGAppsHook (since Java GUIs on Linux use GTK), but by
@@ -76,7 +78,9 @@ stdenv.mkDerivation (finalAttrs: {
 
   meta = {
     homepage = "https://infinitekind.com/moneydance";
-    changelog = "https://infinitekind.com/stabledl/2024_5118/changelog.txt";
+    changelog = "https://infinitekind.com/stabledl/${
+      lib.replaceStrings [ "_" ] [ "." ] finalAttrs.version
+    }/changelog-stable.txt";
     description = "Easy to use and full-featured personal finance app that doesn't compromise your privacy";
     sourceProvenance = [ lib.sourceTypes.binaryBytecode ];
     license = lib.licenses.unfree;
