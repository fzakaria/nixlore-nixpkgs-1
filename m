From: =?utf-8?q?J=C3=B6rg_Thalheim?= <joerg@thalheim.io>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] nixStatic: fix darwin build
Date: Mon, 18 Nov 2024 15:03:57 +0000
Message-ID: <356983.patch.c0a2b079affe@nixpkgs.nixlore.dev>
In-Reply-To: <356983@nixpkgs.nixlore.dev>
References: <356983@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/356983/commits/c0a2b079affe8397f6160baa075a7f017ad0ae9c
X-GitHub-Login: Mic92
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/tools/package-management/nix/common.nix | 17 +++++++++++++++++
 1 file changed, 17 insertions(+)

diff --git a/pkgs/tools/package-management/nix/common.nix b/pkgs/tools/package-management/nix/common.nix
index 62b8e2dbcf3a..1f68cb68ef92 100644
--- a/pkgs/tools/package-management/nix/common.nix
+++ b/pkgs/tools/package-management/nix/common.nix
@@ -53,6 +53,7 @@ in
 , gnutar
 , gtest
 , gzip
+, iconv
 , jq
 , lib
 , libarchive
@@ -163,6 +164,20 @@ self = stdenv.mkDerivation {
     aws-sdk-cpp
   ] ++ lib.optional (atLeast218 && stdenv.hostPlatform.isDarwin) [
     darwin.apple_sdk.libs.sandbox
+  ] ++ lib.optional (stdenv.hostPlatform.isDarwin && stdenv.hostPlatform.isStatic) [
+    # libarchive requires a iconv.pc file to be present
+    (pkgs.runCommand "iconv-pkgconfig" {} ''
+      mkdir -p $out/lib/pkgconfig
+      cat > $out/lib/pkgconfig/iconv.pc <<EOF
+      prefix=${iconv}
+
+      Name: iconv
+      Description: GNU iconv
+      Version: ${lib.getVersion iconv}
+      Libs: -liconv
+      EOF
+    '')
+    iconv
   ] ++ lib.optional (atLeast224 && stdenv.hostPlatform.isDarwin && stdenv.hostPlatform.isx86_64) [
     # Fix the following error with the default x86_64-darwin SDK:
     #
@@ -174,6 +189,8 @@ self = stdenv.mkDerivation {
     (darwinMinVersionHook "10.13")
   ];
 
+  NIX_LDFLAGS = lib.optionalString (stdenv.hostPlatform.isDarwin && stdenv.hostPlatform.isStatic)
+      "-framework CoreFoundation -framework SystemConfiguration";
 
   propagatedBuildInputs = [
     boehmgc
