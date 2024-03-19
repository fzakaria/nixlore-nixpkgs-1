From: "Philip Taron" <philip.taron@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 38/67] Avoid top-level `with ...;` in pkgs/development/skaware-packages/s6-networking/default.nix
Date: Tue, 19 Mar 2024 23:07:49 +0000
Message-ID: <297289.patch.2f2c49fb003f@nixpkgs.nixlore.dev>
In-Reply-To: <297289@nixpkgs.nixlore.dev>
References: <297289@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/297289/commits/2f2c49fb003f096a1b5dd6dc1e906abf75ece6db
X-GitHub-Login: philiptaron
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../s6-networking/default.nix                 | 24 +++++++++++++------
 1 file changed, 17 insertions(+), 7 deletions(-)

diff --git a/pkgs/development/skaware-packages/s6-networking/default.nix b/pkgs/development/skaware-packages/s6-networking/default.nix
index 1b8cd4e88fea..2aa3281c482b 100644
--- a/pkgs/development/skaware-packages/s6-networking/default.nix
+++ b/pkgs/development/skaware-packages/s6-networking/default.nix
@@ -2,11 +2,21 @@
 
 # Whether to build the TLS/SSL tools and what library to use
 # acceptable values: "bearssl", "libressl", false
-, sslSupport ? "bearssl" , libressl, bearssl
+, sslSupport ? "bearssl", libressl, bearssl
 }:
 
-with skawarePackages;
 let
+  inherit (lib) getDev getLib optionals;
+
+  inherit (skawarePackages)
+    buildPackage
+    execline
+    s6
+    s6-dns
+    s6-networking
+    skalibs
+    ;
+
   sslSupportEnabled = sslSupport != false;
   sslLibs = {
     libressl = libressl;
@@ -14,8 +24,8 @@ let
   };
 
 in
-assert sslSupportEnabled -> sslLibs ? ${sslSupport};
 
+assert sslSupportEnabled -> sslLibs ? ${sslSupport};
 
 buildPackage {
   pname = "s6-networking";
@@ -47,11 +57,11 @@ buildPackage {
     "--with-dynlib=${s6.out}/lib"
     "--with-dynlib=${s6-dns.lib}/lib"
   ]
-  ++ (lib.optionals sslSupportEnabled [
+  ++ (optionals sslSupportEnabled [
        "--enable-ssl=${sslSupport}"
-       "--with-include=${lib.getDev sslLibs.${sslSupport}}/include"
-       "--with-lib=${lib.getLib sslLibs.${sslSupport}}/lib"
-       "--with-dynlib=${lib.getLib sslLibs.${sslSupport}}/lib"
+       "--with-include=${getDev sslLibs.${sslSupport}}/include"
+       "--with-lib=${getLib sslLibs.${sslSupport}}/lib"
+       "--with-dynlib=${getLib sslLibs.${sslSupport}}/lib"
      ]);
 
   postInstall = ''
