From: "Sergei Trofimovich" <slyich@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] serd: access to `version` via `finalAttrs`
Date: Mon, 20 Jan 2025 06:36:24 +0000
Message-ID: <375252.patch.95f46cf70bdc@nixpkgs.nixlore.dev>
In-Reply-To: <375252@nixpkgs.nixlore.dev>
References: <375252@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/375252/commits/95f46cf70bdc142b0b7eadfe91b2e8bf8c389aff
X-GitHub-Login: trofi
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/se/serd/package.nix | 8 ++++----
 1 file changed, 4 insertions(+), 4 deletions(-)

diff --git a/pkgs/by-name/se/serd/package.nix b/pkgs/by-name/se/serd/package.nix
index 4c830a3e430e..f7deb8c01c13 100644
--- a/pkgs/by-name/se/serd/package.nix
+++ b/pkgs/by-name/se/serd/package.nix
@@ -13,7 +13,7 @@
   writeScript,
 }:
 
-stdenv.mkDerivation rec {
+stdenv.mkDerivation (finalAttrs: {
   pname = "serd";
   version = "0.32.4";
 
@@ -25,7 +25,7 @@ stdenv.mkDerivation rec {
   ];
 
   src = fetchurl {
-    url = "https://download.drobilla.net/${pname}-${version}.tar.xz";
+    url = "https://download.drobilla.net/serd-${finalAttrs.version}.tar.xz";
     hash = "sha256-y++1aejbaGvoxpyzhmqVOMfLBV6PJCF91qRHHv+n00k=";
   };
 
@@ -55,7 +55,7 @@ stdenv.mkDerivation rec {
       new_version="$(curl -s https://drobilla.net/category/serd/ |
           pcregrep -o1 'download.drobilla.net/serd-([0-9.]+).tar.xz' |
           head -n1)"
-      update-source-version ${pname} "$new_version"
+      update-source-version ${finalAttrs.pname} "$new_version"
     '';
   };
 
@@ -67,4 +67,4 @@ stdenv.mkDerivation rec {
     mainProgram = "serdi";
     platforms = lib.platforms.unix;
   };
-}
+})
