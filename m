From: "ghpzin" <ghpzin@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] untie: modernize
Date: Sun, 30 Mar 2025 12:39:51 +0000
Message-ID: <394593.patch.05a52a2af957@nixpkgs.nixlore.dev>
In-Reply-To: <394593@nixpkgs.nixlore.dev>
References: <394593@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/394593/commits/05a52a2af957025ca8486fc35ce1cc41d043e723
X-GitHub-Login: ghpzin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

- replace `rec` with `finalAttrs`
- remove `with lib;` in `meta`
---
 pkgs/by-name/un/untie/package.nix | 14 +++++++-------
 1 file changed, 7 insertions(+), 7 deletions(-)

diff --git a/pkgs/by-name/un/untie/package.nix b/pkgs/by-name/un/untie/package.nix
index 2bb38695f509..8ef7c90e5e3e 100644
--- a/pkgs/by-name/un/untie/package.nix
+++ b/pkgs/by-name/un/untie/package.nix
@@ -4,11 +4,11 @@
   fetchurl,
 }:
 
-stdenv.mkDerivation rec {
+stdenv.mkDerivation (finalAttrs: {
   pname = "untie";
   version = "0.3";
   src = fetchurl {
-    url = "http://guichaz.free.fr/untie/files/${pname}-${version}.tar.bz2";
+    url = "http://guichaz.free.fr/untie/files/${finalAttrs.pname}-${finalAttrs.version}.tar.bz2";
     sha256 = "1334ngvbi4arcch462mzi5vxvxck4sy1nf0m58116d9xmx83ak0m";
   };
 
@@ -19,12 +19,12 @@ stdenv.mkDerivation rec {
 
   makeFlags = [ "PREFIX=$(out)" ];
 
-  meta = with lib; {
+  meta = {
     description = "Tool to run processes untied from some of the namespaces";
     mainProgram = "untie";
-    maintainers = with maintainers; [ raskin ];
-    platforms = platforms.linux;
-    license = licenses.gpl2Plus;
+    maintainers = with lib.maintainers; [ raskin ];
+    platforms = lib.platforms.linux;
+    license = lib.licenses.gpl2Plus;
   };
 
   passthru = {
@@ -32,4 +32,4 @@ stdenv.mkDerivation rec {
       downloadPage = "http://guichaz.free.fr/untie";
     };
   };
-}
+})
