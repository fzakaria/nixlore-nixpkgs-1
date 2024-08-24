From: "Nick Cao" <nickcao@nichi.co>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] freerdp3: fix cross compilation
Date: Sat, 24 Aug 2024 16:13:07 +0000
Message-ID: <337040.patch.c70a1b2fafaa@nixpkgs.nixlore.dev>
In-Reply-To: <337040@nixpkgs.nixlore.dev>
References: <337040@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/337040/commits/c70a1b2fafaae045e7ce37a0c59c26a19bf957c1
X-GitHub-Login: NickCao
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/applications/networking/remote/freerdp/3.nix | 13 ++++++-------
 1 file changed, 6 insertions(+), 7 deletions(-)

diff --git a/pkgs/applications/networking/remote/freerdp/3.nix b/pkgs/applications/networking/remote/freerdp/3.nix
index 49b412bf7663..814c2e3989ce 100644
--- a/pkgs/applications/networking/remote/freerdp/3.nix
+++ b/pkgs/applications/networking/remote/freerdp/3.nix
@@ -66,9 +66,6 @@
 , remmina
 }:
 
-let
-  cmFlag = flag: if flag then "ON" else "OFF";
-in
 stdenv.mkDerivation (finalAttrs: {
   pname = "freerdp";
   version = "3.8.0";
@@ -171,9 +168,9 @@ stdenv.mkDerivation (finalAttrs: {
   # https://github.com/FreeRDP/FreeRDP/issues/8526#issuecomment-1357134746
   cmakeFlags = [
     "-Wno-dev"
-    "-DCMAKE_INSTALL_LIBDIR=lib"
-    "-DDOCBOOKXSL_DIR=${docbook-xsl-nons}/xml/xsl/docbook"
-  ] ++ lib.mapAttrsToList (k: v: "-D${k}=${cmFlag v}") {
+    (lib.cmakeFeature "CMAKE_INSTALL_LIBDIR" "lib")
+    (lib.cmakeFeature "DOCBOOKXSL_DIR" "${docbook-xsl-nons}/xml/xsl/docbook")
+  ] ++ lib.mapAttrsToList lib.cmakeBool {
     BUILD_TESTING = false; # false is recommended by upstream
     WITH_CAIRO = cairo != null;
     WITH_CUPS = cups != null;
@@ -192,7 +189,9 @@ stdenv.mkDerivation (finalAttrs: {
     WITH_WEBVIEW = false; # avoid introducing webkit2gtk-4.0
     WITH_VAAPI = false; # false is recommended by upstream
     WITH_X11 = true;
-  };
+  } ++ lib.optionals (!stdenv.buildPlatform.canExecute stdenv.hostPlatform) [
+    (lib.cmakeBool "SDL_USE_COMPILED_RESOURCES" false)
+  ];
 
   env.NIX_CFLAGS_COMPILE = toString (lib.optionals stdenv.hostPlatform.isDarwin [
     "-DTARGET_OS_IPHONE=0"
