From: =?utf-8?q?Robert_Sch=C3=BCtz?= <nix@dotlambda.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] postfixadmin: 3.3.13 -> 3.3.15
Date: Tue, 24 Dec 2024 06:14:25 +0000
Message-ID: <367821.patch.e8c99baedce6@nixpkgs.nixlore.dev>
In-Reply-To: <367821@nixpkgs.nixlore.dev>
References: <367821@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/367821/commits/e8c99baedce6fb62e298663048209df0fe912d7c
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Diff: https://github.com/postfixadmin/postfixadmin/compare/postfixadmin-3.3.13...postfixadmin-3.3.15

Changelog: https://github.com/postfixadmin/postfixadmin/releases/tag/postfixadmin-3.3.14
           https://github.com/postfixadmin/postfixadmin/releases/tag/postfixadmin-3.3.15
---
 pkgs/by-name/po/postfixadmin/package.nix | 15 ++++++++++-----
 1 file changed, 10 insertions(+), 5 deletions(-)

diff --git a/pkgs/by-name/po/postfixadmin/package.nix b/pkgs/by-name/po/postfixadmin/package.nix
index 26628e13ea08..3b5062612091 100644
--- a/pkgs/by-name/po/postfixadmin/package.nix
+++ b/pkgs/by-name/po/postfixadmin/package.nix
@@ -2,25 +2,30 @@
 
 stdenv.mkDerivation rec {
   pname = "postfixadmin";
-  version = "3.3.13";
+  version = "3.3.15";
 
   src = fetchFromGitHub {
-    owner = pname;
-    repo = pname;
-    rev = "${pname}-${version}";
-    sha256 = "sha256-46bc34goAcRvaiyW7z0AvIcd8n61TL6vgLQ+y7nNKBQ=";
+    owner = "postfixadmin";
+    repo = "postfixadmin";
+    tag = "postfixadmin-${version}";
+    hash = "sha256-dKdJS9WQ/pPYITP53/Aynls8ZgVF7tAqL9gQEw+u8TM=";
   };
 
   installPhase = ''
+    runHook preInstall
+
     mkdir $out
     cp -r * $out/
     ln -sf /etc/postfixadmin/config.local.php $out/
     ln -sf /var/cache/postfixadmin/templates_c $out/
+
+    runHook postInstall
   '';
 
   passthru.tests = { inherit (nixosTests) postfixadmin; };
 
   meta = {
+    changelog = "https://github.com/postfixadmin/postfixadmin/releases/tag/${src.tag}";
     description = "Web based virtual user administration interface for Postfix mail servers";
     homepage = "https://postfixadmin.sourceforge.io/";
     maintainers = with lib.maintainers; [ globin ];
