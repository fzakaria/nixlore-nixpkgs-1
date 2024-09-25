From: "TomaSajt" <62384384+TomaSajt@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/4] mysql-workbench: fix build by locking swig version to 4.2.1
Date: Wed, 25 Sep 2024 23:16:33 +0000
Message-ID: <344547.patch.9d66ea6f20e9@nixpkgs.nixlore.dev>
In-Reply-To: <344547@nixpkgs.nixlore.dev>
References: <344547@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/344547/commits/9d66ea6f20e95315efb3a7c13f75ba40b75cb547
X-GitHub-Login: TomaSajt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/my/mysql-workbench/package.nix | 10 +++++++++-
 1 file changed, 9 insertions(+), 1 deletion(-)

diff --git a/pkgs/by-name/my/mysql-workbench/package.nix b/pkgs/by-name/my/mysql-workbench/package.nix
index bc33c7259c45..38fa42462732 100644
--- a/pkgs/by-name/my/mysql-workbench/package.nix
+++ b/pkgs/by-name/my/mysql-workbench/package.nix
@@ -45,6 +45,14 @@
 }:
 
 let
+  # for some reason the package doesn't build with swig 4.3.0
+  swig_4_2 = swig.overrideAttrs (prevAttrs: {
+    version = "4.2.1";
+    src = prevAttrs.src.override {
+      hash = "sha256-VlUsiRZLScmbC7hZDzKqUr9481YXVwo0eXT/jy6Fda8=";
+    };
+  });
+
   inherit (python3.pkgs) paramiko pycairo pyodbc;
 in
 stdenv.mkDerivation (finalAttrs: {
@@ -93,7 +101,7 @@ stdenv.mkDerivation (finalAttrs: {
     ninja
     pkg-config
     jre
-    swig
+    swig_4_2
     wrapGAppsHook3
   ];
 
