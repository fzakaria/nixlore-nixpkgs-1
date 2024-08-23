From: "Elliot Cameron" <nixpkgs-commits@deshaw.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 046/100] dotnet: use krb5 lib output
Date: Fri, 23 Aug 2024 07:59:08 +0000
Message-ID: <336718.patch.28290731fb94@nixpkgs.nixlore.dev>
In-Reply-To: <336718@nixpkgs.nixlore.dev>
References: <336718@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/336718/commits/28290731fb94876aa1a9fa7c0efbc3373ab41e70
X-GitHub-Login: vcunat
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/compilers/dotnet/vmr.nix | 8 ++++----
 1 file changed, 4 insertions(+), 4 deletions(-)

diff --git a/pkgs/development/compilers/dotnet/vmr.nix b/pkgs/development/compilers/dotnet/vmr.nix
index 8fd7cce1aa94..0a89e558915a 100644
--- a/pkgs/development/compilers/dotnet/vmr.nix
+++ b/pkgs/development/compilers/dotnet/vmr.nix
@@ -11,7 +11,7 @@
 , zlib
 , icu
 , lttng-ust_2_12
-, libkrb5
+, krb5
 , glibcLocales
 , ensureNewerSourcesForZipFilesHook
 , darwin
@@ -98,13 +98,13 @@ in stdenv.mkDerivation rec {
     openssl
   ]
   ++ lib.optionals isLinux [
-    libkrb5
+    krb5
     lttng-ust_2_12
   ]
   ++ lib.optionals isDarwin (with apple_sdk.frameworks; [
     xcbuild
     swift
-    (libkrb5.overrideAttrs (old: {
+    (krb5.overrideAttrs (old: {
       # the propagated build inputs break swift compilation
       buildInputs = old.buildInputs ++ old.propagatedBuildInputs;
       propagatedBuildInputs = [];
@@ -249,7 +249,7 @@ in stdenv.mkDerivation rec {
 
     substituteInPlace \
       src/runtime/src/native/libs/System.Net.Security.Native/pal_gssapi.c \
-      --replace-fail '"libgssapi_krb5.so.2"' '"${libkrb5}/lib/libgssapi_krb5.so.2"'
+      --replace-fail '"libgssapi_krb5.so.2"' '"${lib.getLib krb5}/lib/libgssapi_krb5.so.2"'
 
     substituteInPlace \
       src/runtime/src/native/libs/System.Globalization.Native/pal_icushim.c \
