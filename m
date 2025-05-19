From: "Thomas Bereknyei" <tomberek@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] nixStatic: fix outputs and remove unit-tests
Date: Mon, 19 May 2025 20:05:55 +0000
Message-ID: <408846.patch.bc11e002c10d@nixpkgs.nixlore.dev>
In-Reply-To: <408846@nixpkgs.nixlore.dev>
References: <408846@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/408846/commits/bc11e002c10d7d5906f0a1ee40ddf8d38077116b
X-GitHub-Login: tomberek
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/tools/package-management/nix/common-meson.nix | 14 ++++++--------
 1 file changed, 6 insertions(+), 8 deletions(-)

diff --git a/pkgs/tools/package-management/nix/common-meson.nix b/pkgs/tools/package-management/nix/common-meson.nix
index 8775feab540f..b83685581560 100644
--- a/pkgs/tools/package-management/nix/common-meson.nix
+++ b/pkgs/tools/package-management/nix/common-meson.nix
@@ -92,7 +92,7 @@ stdenv.mkDerivation (finalAttrs: {
       "out"
       "dev"
     ]
-    ++ lib.optionals enableDocumentation [
+    ++ lib.optionals (enableDocumentation && !enableStatic) [
       "man"
       "doc"
     ];
@@ -137,7 +137,7 @@ stdenv.mkDerivation (finalAttrs: {
       boost
       brotli
       bzip2
-      curl
+      (if enableStatic then curl.override { pslSupport = false; } else curl)
       editline
       libgit2
       libsodium
@@ -192,16 +192,14 @@ stdenv.mkDerivation (finalAttrs: {
 
   mesonFlags =
     [
-      (lib.mesonBool "unit-tests" (stdenv.buildPlatform.canExecute stdenv.hostPlatform))
+      (lib.mesonBool "unit-tests" (stdenv.buildPlatform.canExecute stdenv.hostPlatform && !enableStatic))
       (lib.mesonBool "bindings" false)
       (lib.mesonOption "libstore:store-dir" storeDir)
       (lib.mesonOption "libstore:localstatedir" stateDir)
       (lib.mesonOption "libstore:sysconfdir" confDir)
       (lib.mesonEnable "libutil:cpuid" stdenv.hostPlatform.isx86_64)
       (lib.mesonEnable "libstore:seccomp-sandboxing" withLibseccomp)
-      (lib.mesonBool "libstore:embedded-sandbox-shell" (
-        stdenv.hostPlatform.isLinux && stdenv.hostPlatform.isStatic
-      ))
+      (lib.mesonBool "libstore:embedded-sandbox-shell" (stdenv.hostPlatform.isLinux && enableStatic))
       (lib.mesonBool "doc-gen" enableDocumentation)
     ]
     ++ lib.optionals stdenv.hostPlatform.isLinux [
@@ -226,7 +224,7 @@ stdenv.mkDerivation (finalAttrs: {
     ''
     + ''
       # nixStatic otherwise does not find its man pages in tests.
-      export MANPATH=$man/share/man:$MANPATH
+      export MANPATH=${if enableStatic then "$out" else "$man"}/share/man:$MANPATH
     '';
 
   separateDebugInfo = stdenv.hostPlatform.isLinux && enableStatic;
@@ -274,7 +272,7 @@ stdenv.mkDerivation (finalAttrs: {
     license = licenses.lgpl21Plus;
     inherit maintainers teams;
     platforms = platforms.unix;
-    outputsToInstall = [ "out" ] ++ optional enableDocumentation "man";
+    outputsToInstall = [ "out" ] ++ optional (enableDocumentation && !enableStatic) "man";
     mainProgram = "nix";
   };
 })
