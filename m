From: =?utf-8?q?Sandro_J=C3=A4ckel?= <sandro.jaeckel@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] fetchurl: add passthru resolvedUrl
Date: Tue, 15 Apr 2025 11:44:36 +0000
Message-ID: <398843.patch.aa9a2250c84d@nixpkgs.nixlore.dev>
In-Reply-To: <398843@nixpkgs.nixlore.dev>
References: <398843@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/398843/commits/aa9a2250c84d5cc0b9e6748b52c88c582420fdea
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This can be used to resolve mirror:// style URLs to a full URL any http
tool understands.
---
 pkgs/build-support/fetchurl/default.nix | 14 +++++++++++++-
 1 file changed, 13 insertions(+), 1 deletion(-)

diff --git a/pkgs/build-support/fetchurl/default.nix b/pkgs/build-support/fetchurl/default.nix
index 65831e73a0b8..6d86386e051a 100644
--- a/pkgs/build-support/fetchurl/default.nix
+++ b/pkgs/build-support/fetchurl/default.nix
@@ -192,6 +192,18 @@ let
       }
     else
       throw "fetchurl requires a hash for fixed-output derivation: ${lib.generators.toPretty urls_}";
+
+  resolvedUrl =
+    let
+      mirrorSplit = lib.match "mirror://([[:alpha:]]+)/(.+)" url;
+      mirrorName = lib.head mirrorSplit;
+      mirrorList =
+        if lib.hasAttr mirrorName mirrors then
+          mirrors."${mirrorName}"
+        else
+          throw "unknown mirror:// site ${mirrorName}";
+    in
+    if mirrorName == null then url else "${lib.head mirrorList}${lib.elemAt mirrorSplit 1}";
 in
 
 assert
@@ -279,7 +291,7 @@ stdenvNoCC.mkDerivation (
 
     inherit meta;
     passthru = {
-      inherit url;
+      inherit url resolvedUrl;
     }
     // passthru;
   }
