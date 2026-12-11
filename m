From: "Yiyu Zhou" <yiyu@yiyuzhou.io>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/7] kea: enable strictDeps and structuredAttrs
Date: Fri, 11 Dec 2026 20:29:56 +0000
Message-ID: <601014.patch.cfb7faae3233@nixpkgs.nixlore.dev>
In-Reply-To: <601014@nixpkgs.nixlore.dev>
References: <601014@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/601014/commits/cfb7faae3233770c7f66a5958aa1935b5c75678c
X-GitHub-Login: yzhou216
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/ke/kea/package.nix | 10 +++++++++-
 1 file changed, 9 insertions(+), 1 deletion(-)

diff --git a/pkgs/by-name/ke/kea/package.nix b/pkgs/by-name/ke/kea/package.nix
index 2af1afb42ce8..2dfe50db0a22 100644
--- a/pkgs/by-name/ke/kea/package.nix
+++ b/pkgs/by-name/ke/kea/package.nix
@@ -12,6 +12,7 @@
   python3Packages,
 
   # runtime
+  bashNonInteractive,
   boost,
   log4cplus,
   openssl,
@@ -73,6 +74,9 @@ stdenv.mkDerivation (finalAttrs: {
     done
   '';
 
+  strictDeps = true;
+  __structuredAttrs = true;
+
   nativeBuildInputs = [
     bison
     flex
@@ -84,9 +88,13 @@ stdenv.mkDerivation (finalAttrs: {
   ++ (with python3Packages; [
     sphinx
     sphinx-rtd-theme
-  ]);
+  ])
+  ++ lib.optionals withMysql [
+    libmysqlclient # mariadb_config
+  ];
 
   buildInputs = [
+    bashNonInteractive # Shebangs of keactrl, kea-admin and database scripts
     boost
     log4cplus
     openssl
