From: "Weijia Wang" <9713184+wegank@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 13/14] librandombytes, lib25519: cleanup
Date: Thu, 13 Jun 2024 17:37:50 +0000
Message-ID: <319618.patch.76653abe47ea@nixpkgs.nixlore.dev>
In-Reply-To: <319618@nixpkgs.nixlore.dev>
References: <319618@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/319618/commits/76653abe47ead1d089fc075d67d2e8ce3f86beb8
X-GitHub-Login: jleightcap
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/li/lib25519/package.nix       | 32 ++++++++++++++--------
 pkgs/by-name/li/librandombytes/package.nix |  5 ++++
 2 files changed, 26 insertions(+), 11 deletions(-)

diff --git a/pkgs/by-name/li/lib25519/package.nix b/pkgs/by-name/li/lib25519/package.nix
index 888643415921..90d377948f93 100644
--- a/pkgs/by-name/li/lib25519/package.nix
+++ b/pkgs/by-name/li/lib25519/package.nix
@@ -5,43 +5,53 @@
   fetchzip,
   librandombytes,
   libcpucycles,
-  system ? builtins.currentSystem,
 }:
-stdenv.mkDerivation (prev: {
+stdenv.mkDerivation (finalAttrs: {
   pname = "lib25519";
   version = "20240321";
 
   src = fetchzip {
-    url = "https://lib25519.cr.yp.to/lib25519-${prev.version}.tar.gz";
+    url = "https://lib25519.cr.yp.to/lib25519-${finalAttrs.version}.tar.gz";
     hash = "sha256-R10Q803vCjIZCS4Z/uErsx547RaXfAELGQm9NuNhw+I=";
   };
 
-  preConfigure = ''
+  patches = [ ./environment-variable-tools.patch ];
+
+  postPatch = ''
     patchShebangs configure
     patchShebangs scripts-build
   '';
-  doInstallCheck = true;
-  installCheckPhase = ''
-    $out/bin/lib25519-test
-  '';
 
   # NOTE: lib25519 uses a custom Python `./configure`: it does not expect standard
   # autoconfig --build --host etc. arguments: disable
   # Pass the hostPlatform string
   configurePhase = ''
     runHook preConfigure
-    ./configure --host=${system} --prefix=$out
+    ./configure --host=${stdenv.buildPlatform.system} --prefix=$out
     runHook postConfigure
   '';
 
-  patches = [ ./environment-variable-tools.patch ];
-
   nativeBuildInputs = [ python3 ];
   buildInputs = [
     librandombytes
     libcpucycles
   ];
 
+  preFixup = lib.optionalString stdenv.isDarwin ''
+    install_name_tool -id "$out/lib/lib25519.1.dylib" "$out/lib/lib25519.1.dylib"
+    for f in $out/bin/*; do
+      install_name_tool -change "lib25519.1.dylib" "$out/lib/lib25519.1.dylib" "$f"
+    done
+  '';
+
+  # failure: crypto_pow does not handle p=q overlap
+  doInstallCheck = !stdenv.isDarwin;
+  installCheckPhase = ''
+    runHook preInstallCheck
+    $out/bin/lib25519-test
+    runHook postInstallCheck
+  '';
+
   meta = {
     homepage = "https://randombytes.cr.yp.to/";
     description = "A simple API for applications generating fresh randomness";
diff --git a/pkgs/by-name/li/librandombytes/package.nix b/pkgs/by-name/li/librandombytes/package.nix
index fa12ca954bdc..f36a94018e75 100644
--- a/pkgs/by-name/li/librandombytes/package.nix
+++ b/pkgs/by-name/li/librandombytes/package.nix
@@ -46,6 +46,11 @@ stdenv.mkDerivation (finalAttrs: {
 
   buildInputs = [ openssl ];
 
+  preFixup = lib.optionalString stdenv.isDarwin ''
+    install_name_tool -id "$out/lib/librandombytes-kernel.1.dylib" "$out/lib/librandombytes-kernel.1.dylib"
+    install_name_tool -change "librandombytes-kernel.1.dylib" "$out/lib/librandombytes-kernel.1.dylib" "$out/bin/randombytes-info"
+  '';
+
   meta = {
     homepage = "https://randombytes.cr.yp.to/";
     description = "A simple API for applications generating fresh randomness";
