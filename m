From: "Kamillaova" <me@kamillaova.dev>
To: nixpkgs@nixlore.dev
Subject: [PATCH 6/7] postfixadmin: allow changing `config.local.php` and `templates_c` path
Date: Fri, 06 Dec 2024 17:45:45 +0000
Message-ID: <362517.patch.bef3ba79b24c@nixpkgs.nixlore.dev>
In-Reply-To: <362517@nixpkgs.nixlore.dev>
References: <362517@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/362517/commits/bef3ba79b24c05892fab14ece706bf31eb0afa9c
X-GitHub-Login: Kamillaova
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/po/postfixadmin/package.nix | 7 +++++--
 1 file changed, 5 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/po/postfixadmin/package.nix b/pkgs/by-name/po/postfixadmin/package.nix
index e766003d1b34..7b839fb3b6e4 100644
--- a/pkgs/by-name/po/postfixadmin/package.nix
+++ b/pkgs/by-name/po/postfixadmin/package.nix
@@ -3,6 +3,9 @@
   stdenv,
   fetchFromGitHub,
   nixosTests,
+
+  configLocalPath ? "/etc/postfixadmin/config.local.php",
+  templatesCachePath ? "/var/cache/postfixadmin/templates_c",
 }:
 stdenv.mkDerivation (finalAttrs: {
   pname = "postfixadmin";
@@ -18,8 +21,8 @@ stdenv.mkDerivation (finalAttrs: {
   installPhase = ''
     mkdir $out
     cp -r * $out/
-    ln -sf /etc/postfixadmin/config.local.php $out/
-    ln -sf /var/cache/postfixadmin/templates_c $out/
+    ln -sf '${configLocalPath}' $out/config.local.php
+    ln -sf '${templatesCachePath}' $out/templates_c
   '';
 
   passthru.tests = { inherit (nixosTests) postfixadmin; };
