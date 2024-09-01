From: "Anderson Torres" <torres.anderson.85@protonmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 4/5] bozohttpd: nixfmt-rfc-style
Date: Sun, 01 Sep 2024 15:28:25 +0000
Message-ID: <338834.patch.7be9afd71c8f@nixpkgs.nixlore.dev>
In-Reply-To: <338834@nixpkgs.nixlore.dev>
References: <338834@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/338834/commits/7be9afd71c8feda8bc77a874350258a890e66222
X-GitHub-Login: AndersonTorres
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/bo/bozohttpd/package.nix | 96 ++++++++++++++++-----------
 1 file changed, 56 insertions(+), 40 deletions(-)

diff --git a/pkgs/by-name/bo/bozohttpd/package.nix b/pkgs/by-name/bo/bozohttpd/package.nix
index 0aad8168ffa8..cf54fd1de87a 100644
--- a/pkgs/by-name/bo/bozohttpd/package.nix
+++ b/pkgs/by-name/bo/bozohttpd/package.nix
@@ -1,24 +1,26 @@
-{ lib
-, stdenv
-, fetchurl
-, bmake
-, groff
-, inetutils
-, wget
-, openssl
-, libxcrypt
-, minimal ? false
-, userSupport ? !minimal
-, cgiSupport ? !minimal
-, dirIndexSupport ? !minimal
-, dynamicContentSupport ? !minimal
-, sslSupport ? !minimal
-, luaSupport ? !minimal
-, lua
-, htpasswdSupport ? !minimal
+{
+  lib,
+  stdenv,
+  fetchurl,
+  bmake,
+  groff,
+  inetutils,
+  wget,
+  openssl,
+  libxcrypt,
+  minimal ? false,
+  userSupport ? !minimal,
+  cgiSupport ? !minimal,
+  dirIndexSupport ? !minimal,
+  dynamicContentSupport ? !minimal,
+  sslSupport ? !minimal,
+  luaSupport ? !minimal,
+  lua,
+  htpasswdSupport ? !minimal,
 }:
 
-let inherit (lib) optional optionals;
+let
+  inherit (lib) optional optionals;
 in
 stdenv.mkDerivation rec {
   pname = "bozohttpd";
@@ -31,36 +33,50 @@ stdenv.mkDerivation rec {
     hash = "sha512-fr1PnyYAS3wkpmj/npRC3A87UL9LIXw4thlM4GfrtlJbuX5EkWGVJnHJW/EmYp7z+N91dcdRJgdO79l6WJsKpg==";
   };
 
-  buildInputs = [ openssl libxcrypt ] ++ optional (luaSupport) lua;
-  nativeBuildInputs = [ bmake groff ];
+  buildInputs = [
+    openssl
+    libxcrypt
+  ] ++ optional (luaSupport) lua;
+  nativeBuildInputs = [
+    bmake
+    groff
+  ];
 
-  COPTS = [
-    "-D_DEFAULT_SOURCE"
-    "-D_GNU_SOURCE"
+  COPTS =
+    [
+      "-D_DEFAULT_SOURCE"
+      "-D_GNU_SOURCE"
 
-    # ensure that we can serve >2GB files even on 32-bit systems.
-    "-D_LARGEFILE_SOURCE"
-    "-D_FILE_OFFSET_BITS=64"
+      # ensure that we can serve >2GB files even on 32-bit systems.
+      "-D_LARGEFILE_SOURCE"
+      "-D_FILE_OFFSET_BITS=64"
 
-    # unpackaged dependency: https://man.netbsd.org/blocklist.3
-    "-DNO_BLOCKLIST_SUPPORT"
-  ]
-  ++ optional (!userSupport) "-DNO_USER_SUPPORT"
-  ++ optional (!dirIndexSupport) "-DNO_DIRINDEX_SUPPORT"
-  ++ optional (!dynamicContentSupport) "-DNO_DYNAMIC_CONTENT"
-  ++ optional (!luaSupport) "-DNO_LUA_SUPPORT"
-  ++ optional (!sslSupport) "-DNO_SSL_SUPPORT"
-  ++ optional (!cgiSupport) "-DNO_CGIBIN_SUPPORT"
-  ++ optional (htpasswdSupport) "-DDO_HTPASSWD";
+      # unpackaged dependency: https://man.netbsd.org/blocklist.3
+      "-DNO_BLOCKLIST_SUPPORT"
+    ]
+    ++ optional (!userSupport) "-DNO_USER_SUPPORT"
+    ++ optional (!dirIndexSupport) "-DNO_DIRINDEX_SUPPORT"
+    ++ optional (!dynamicContentSupport) "-DNO_DYNAMIC_CONTENT"
+    ++ optional (!luaSupport) "-DNO_LUA_SUPPORT"
+    ++ optional (!sslSupport) "-DNO_SSL_SUPPORT"
+    ++ optional (!cgiSupport) "-DNO_CGIBIN_SUPPORT"
+    ++ optional (htpasswdSupport) "-DDO_HTPASSWD";
 
-  _LDADD = [ "-lm" ]
+  _LDADD =
+    [ "-lm" ]
     ++ optional (stdenv.hostPlatform.libc != "libSystem") "-lcrypt"
     ++ optional (luaSupport) "-llua"
-    ++ optionals (sslSupport) [ "-lssl" "-lcrypto" ];
+    ++ optionals (sslSupport) [
+      "-lssl"
+      "-lcrypto"
+    ];
   makeFlags = [ "LDADD=$(_LDADD)" ];
 
   doCheck = true;
-  nativeCheckInputs = [ inetutils wget ];
+  nativeCheckInputs = [
+    inetutils
+    wget
+  ];
   checkFlags = optional (!cgiSupport) "CGITESTS=";
 
   meta = with lib; {
