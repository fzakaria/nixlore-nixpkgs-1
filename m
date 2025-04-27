From: "Petr Zahradnik" <junior@zahradnik.cz>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] otwp: fix build on GCC 14
Date: Sun, 27 Apr 2025 12:28:30 +0000
Message-ID: <402268.patch.ed3da24d1d69@nixpkgs.nixlore.dev>
In-Reply-To: <402268@nixpkgs.nixlore.dev>
References: <402268@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/402268/commits/ed3da24d1d693d7b454c848445f27483a467806d
X-GitHub-Login: petrzjunior
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/ot/otpw/package.nix | 28 ++++++++++++++++++++++------
 1 file changed, 22 insertions(+), 6 deletions(-)

diff --git a/pkgs/by-name/ot/otpw/package.nix b/pkgs/by-name/ot/otpw/package.nix
index 3bac1ca3eb4e..c83b44e472d2 100644
--- a/pkgs/by-name/ot/otpw/package.nix
+++ b/pkgs/by-name/ot/otpw/package.nix
@@ -8,14 +8,15 @@
   procps,
   unixtools,
   util-linux,
+  versionCheckHook,
 }:
 
-stdenv.mkDerivation rec {
+stdenv.mkDerivation (finalAttrs: {
   pname = "otpw";
   version = "1.5";
 
   src = fetchurl {
-    url = "https://www.cl.cam.ac.uk/~mgk25/download/otpw-${version}.tar.gz";
+    url = "https://www.cl.cam.ac.uk/~mgk25/download/otpw-${finalAttrs.version}.tar.gz";
     hash = "sha256-mKyjimHHcTZ3uW8kQmynBTSAwP0HfZGx6ZvJ+SzLgyo=";
   };
 
@@ -34,6 +35,17 @@ stdenv.mkDerivation rec {
     pam
   ];
 
+  env.NIX_CFLAGS_COMPILE = toString [
+    # demologin.c:132:25: error: implicit declaration of function 'crypt' []
+    #   132 |     if (!user || strcmp(crypt(password, user->pwd.pw_passwd),
+    "-Wno-error=implicit-function-declaration"
+    # demologin.c:132:25: error: passing argument 1 of 'strcmp' makes pointer from integer without a cast []
+    #   132 |     if (!user || strcmp(crypt(password, user->pwd.pw_passwd),
+    "-Wno-error=int-conversion"
+  ];
+
+  enableParallelBuilding = true;
+
   installPhase = ''
     mkdir -p $out/bin $out/lib/security $out/share/man/man{1,8}
     cp pam_*.so $out/lib/security
@@ -46,12 +58,16 @@ stdenv.mkDerivation rec {
     "stackprotector"
   ];
 
-  meta = with lib; {
+  nativeInstallCheckInputs = [ versionCheckHook ];
+  versionCheckProgram = "${placeholder "out"}/bin/${finalAttrs.meta.mainProgram}";
+  doInstallCheck = true;
+
+  meta = {
     description = "One-time password login package";
     mainProgram = "otpw-gen";
     homepage = "http://www.cl.cam.ac.uk/~mgk25/otpw.html";
-    license = licenses.gpl2Plus;
+    license = lib.licenses.gpl2Plus;
     maintainers = [ ];
-    platforms = platforms.linux;
+    platforms = lib.platforms.linux;
   };
-}
+})
