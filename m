From: "Anton Mosich" <anton@mosich.at>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] pgcopydb: install man pages
Date: Thu, 19 Jun 2025 09:40:36 +0000
Message-ID: <418115.patch.e22031008817@nixpkgs.nixlore.dev>
In-Reply-To: <418115@nixpkgs.nixlore.dev>
References: <418115@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/418115/commits/e22031008817aa9236e719ea9ced95fe65a275b7
X-GitHub-Login: antonmosich
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/pg/pgcopydb/package.nix | 6 ++++++
 1 file changed, 6 insertions(+)

diff --git a/pkgs/by-name/pg/pgcopydb/package.nix b/pkgs/by-name/pg/pgcopydb/package.nix
index f01025740d26..d2c62ea3011a 100644
--- a/pkgs/by-name/pg/pgcopydb/package.nix
+++ b/pkgs/by-name/pg/pgcopydb/package.nix
@@ -12,6 +12,7 @@
   sqlite,
   testers,
   zlib,
+  python3Packages,
 }:
 
 clangStdenv.mkDerivation (finalAttrs: {
@@ -39,6 +40,7 @@ clangStdenv.mkDerivation (finalAttrs: {
       readline
       sqlite
       zlib
+      python3Packages.sphinxHook
     ]
     ++ lib.optionals clangStdenv.hostPlatform.isLinux [
       pam
@@ -46,6 +48,10 @@ clangStdenv.mkDerivation (finalAttrs: {
 
   hardeningDisable = [ "format" ];
 
+  sphinxBuilders = [
+    "man"
+  ];
+
   installPhase = ''
     runHook preInstall
 
