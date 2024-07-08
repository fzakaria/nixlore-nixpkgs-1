From: "Michael Glass" <me@mike.is>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/4] mydumper: fix darwin build
Date: Mon, 08 Jul 2024 15:40:39 +0000
Message-ID: <325566.patch.c443230cc50d@nixpkgs.nixlore.dev>
In-Reply-To: <325566@nixpkgs.nixlore.dev>
References: <325566@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/325566/commits/c443230cc50d951fe552a2e7ae41581e5a181957
X-GitHub-Login: michaelglass
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/my/mydumper/package.nix | 12 ++++++++++--
 1 file changed, 10 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/my/mydumper/package.nix b/pkgs/by-name/my/mydumper/package.nix
index 89b5afb6479d..07a9f86a4814 100644
--- a/pkgs/by-name/my/mydumper/package.nix
+++ b/pkgs/by-name/my/mydumper/package.nix
@@ -36,7 +36,15 @@ stdenv.mkDerivation rec {
     "-DMYSQL_INCLUDE_DIR=${lib.getDev libmysqlclient}/include/mysql"
   ];
 
-  env.NIX_CFLAGS_COMPILE = "-Wno-error=maybe-uninitialized";
+  env.NIX_CFLAGS_COMPILE = (
+    if stdenv.isDarwin then
+      toString [
+        "-Wno-error=deprecated-non-prototype"
+        "-Wno-error=format"
+      ]
+    else
+      "-Wno-error=maybe-uninitialized"
+  );
 
   postPatch = ''
     # as of mydumper v0.14.5-1, mydumper tries to install its config to /etc
@@ -59,7 +67,7 @@ stdenv.mkDerivation rec {
     homepage = "https://github.com/mydumper/mydumper";
     changelog = "https://github.com/mydumper/mydumper/releases/tag/v${version}";
     license = licenses.gpl3Plus;
-    platforms = platforms.linux;
+    platforms = lib.platforms.unix;
     maintainers = with maintainers; [ izorkin ];
   };
 }
