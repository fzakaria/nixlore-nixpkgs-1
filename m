From: "Benedikt Ritter" <beneritter@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] jdt-language-server
Date: Tue, 23 Jan 2024 20:29:53 +0000
Message-ID: <283304.patch.f1d1efdc0515@nixpkgs.nixlore.dev>
In-Reply-To: <283304@nixpkgs.nixlore.dev>
References: <283304@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/283304/commits/f1d1efdc0515e8c5e13c74a590b2bde6a49dfdd8
X-GitHub-Login: britter
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

- Update to latest release.
- Call preInstall and postInstall hooks from installPhase to make customizing the derivation easier.
---
 .../language-servers/jdt-language-server/default.nix   | 10 +++++++---
 1 file changed, 7 insertions(+), 3 deletions(-)

diff --git a/pkgs/development/tools/language-servers/jdt-language-server/default.nix b/pkgs/development/tools/language-servers/jdt-language-server/default.nix
index 3de28f65145f..f626ccaab979 100644
--- a/pkgs/development/tools/language-servers/jdt-language-server/default.nix
+++ b/pkgs/development/tools/language-servers/jdt-language-server/default.nix
@@ -7,12 +7,12 @@
 
 stdenv.mkDerivation rec {
   pname = "jdt-language-server";
-  version = "1.26.0";
-  timestamp = "202307271613";
+  version = "1.31.0";
+  timestamp = "202401111522";
 
   src = fetchurl {
     url = "https://download.eclipse.org/jdtls/milestones/${version}/jdt-language-server-${version}-${timestamp}.tar.gz";
-    sha256 = "sha256-ul/l7jsqg5UofiSu8gzm4Xg0z46HcRfmyqysamiKbFM=";
+    sha256 = "sha256-bCX2LQt00d2SqxmvuvvlBB6wbCuFPqtX9/Qv5v6wH3w=";
   };
 
   sourceRoot = ".";
@@ -31,6 +31,8 @@ stdenv.mkDerivation rec {
       configDir = if stdenv.isDarwin then "config_mac" else "config_linux";
     in
       ''
+      runHook preInstall
+
       # Copy jars
       install -D -t $out/share/java/plugins/ plugins/*.jar
 
@@ -89,6 +91,8 @@ stdenv.mkDerivation rec {
         --add-flags "--add-modules=ALL-SYSTEM" \
         --add-flags "--add-opens java.base/java.util=ALL-UNNAMED" \
         --add-flags "--add-opens java.base/java.lang=ALL-UNNAMED"
+
+      runHook postInstall
     '';
 
   meta = with lib; {
