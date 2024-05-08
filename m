From: "Augusto Melo" <4723788+augustomelo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/6] style: apply nixfmt
Date: Wed, 08 May 2024 20:51:55 +0000
Message-ID: <310201.patch.115bff5747ba@nixpkgs.nixlore.dev>
In-Reply-To: <310201@nixpkgs.nixlore.dev>
References: <310201@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/310201/commits/115bff5747ba2ce40f49bc9e24460999d157bf90
X-GitHub-Login: augustomelo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/tools/networking/zap/default.nix | 11 ++++++++---
 1 file changed, 8 insertions(+), 3 deletions(-)

diff --git a/pkgs/tools/networking/zap/default.nix b/pkgs/tools/networking/zap/default.nix
index 8662a1a00be8..cb652b4ba71b 100644
--- a/pkgs/tools/networking/zap/default.nix
+++ b/pkgs/tools/networking/zap/default.nix
@@ -5,11 +5,13 @@ let
   version = "2.15.0";
   sources = {
     linux = fetchurl {
-      url = "https://github.com/zaproxy/zaproxy/releases/download/v${version}/ZAP_${version}_Linux.tar.gz";
+      url =
+        "https://github.com/zaproxy/zaproxy/releases/download/v${version}/ZAP_${version}_Linux.tar.gz";
       sha256 = "sha256-ZBDhlrqrRYqSBOKar7V0X8oAOipsA4byxuXAS2diH6c=";
     };
     darwin-x86_64 = fetchurl {
-      url = "https://github.com/zaproxy/zaproxy/releases/download/v${version}/ZAP_${version}.dmg";
+      url =
+        "https://github.com/zaproxy/zaproxy/releases/download/v${version}/ZAP_${version}.dmg";
       sha256 = "sha256-rgJUA+Rs3v/wE80MO4jY7cWhg6dtqmPLYsfGKQBTN6U=";
     };
     darwin-aarch64 = fetchurl {
@@ -33,7 +35,10 @@ let
   darwin = stdenv.mkDerivation {
     inherit pname version meta;
 
-    src = if stdenv.isAarch64 then sources.darwin-aarch64 else sources.darwin-x86_64;
+    src = if stdenv.isAarch64 then
+      sources.darwin-aarch64
+    else
+      sources.darwin-x86_64;
 
     nativeBuildInputs = [ undmg ];
     sourceRoot = ".";
