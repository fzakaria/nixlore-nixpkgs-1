From: =?utf-8?b?QWxqYXrMjCAiZzVwdyIgU3JlYnJuaWPMjA==?= <me@g5pw.me>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] kanidm: add support for Darwin
Date: Wed, 25 Sep 2024 08:41:43 +0000
Message-ID: <344391.patch.92c40df97f94@nixpkgs.nixlore.dev>
In-Reply-To: <344391@nixpkgs.nixlore.dev>
References: <344391@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/344391/commits/92c40df97f94bfd4f8db8d8fefbae599e5825df2
X-GitHub-Login: g5pw
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/ka/kanidm/package.nix | 14 ++++++++++----
 1 file changed, 10 insertions(+), 4 deletions(-)

diff --git a/pkgs/by-name/ka/kanidm/package.nix b/pkgs/by-name/ka/kanidm/package.nix
index cfa9e43ba7ff..2b78d6864dd9 100644
--- a/pkgs/by-name/ka/kanidm/package.nix
+++ b/pkgs/by-name/ka/kanidm/package.nix
@@ -14,6 +14,7 @@
 , bashInteractive
 , rust-jemalloc-sys
 , kanidm
+, darwin
 # If this is enabled, kanidm will be built with two patches allowing both
 # oauth2 basic secrets and admin credentials to be provisioned.
 # This is NOT officially supported (and will likely never be),
@@ -25,6 +26,7 @@
 
 let
   arch = if stdenv.hostPlatform.isx86_64 then "x86_64" else "generic";
+  dylibext = if stdenv.hostPlatform.isDarwin then "dylib" else "so";
 in
 rustPlatform.buildRustPackage rec {
   pname = "kanidm";
@@ -71,11 +73,15 @@ rustPlatform.buildRustPackage rec {
   ];
 
   buildInputs = [
-    udev
     openssl
     sqlite
     pam
     rust-jemalloc-sys
+  ] ++ lib.optionals stdenv.hostPlatform.isDarwin [
+    darwin.Security
+    darwin.apple_sdk.frameworks.CoreServices
+  ] ++ lib.optionals stdenv.hostPlatform.isLinux [
+    udev
   ];
 
   # The UI needs to be in place before the tests are run.
@@ -101,8 +107,8 @@ rustPlatform.buildRustPackage rec {
       --zsh $releaseDir/build/completions/_*
 
     # PAM and NSS need fix library names
-    mv $out/lib/libnss_kanidm.so $out/lib/libnss_kanidm.so.2
-    mv $out/lib/libpam_kanidm.so $out/lib/pam_kanidm.so
+    mv $out/lib/libnss_kanidm.${dylibext} $out/lib/libnss_kanidm.${dylibext}.2
+    mv $out/lib/libpam_kanidm.${dylibext} $out/lib/pam_kanidm.${dylibext}
   '';
 
   passthru = {
@@ -130,7 +136,7 @@ rustPlatform.buildRustPackage rec {
     description = "Simple, secure and fast identity management platform";
     homepage = "https://github.com/kanidm/kanidm";
     license = licenses.mpl20;
-    platforms = platforms.linux;
+    platforms = platforms.linux ++ platforms.darwin;
     maintainers = with maintainers; [ adamcstephens erictapen Flakebi ];
   };
 }
