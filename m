From: "David McFarland" <corngood@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 097/100] jam: fix OS determination on linux
Date: Tue, 15 Oct 2024 09:47:16 +0000
Message-ID: <348746.patch.bce43b00d208@nixpkgs.nixlore.dev>
In-Reply-To: <348746@nixpkgs.nixlore.dev>
References: <348746@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/348746/commits/bce43b00d2083be253eb548802f27706ffb4e685
X-GitHub-Login: vinylen
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/ja/jam/package.nix | 35 +++++++++++++++++++--------------
 1 file changed, 20 insertions(+), 15 deletions(-)

diff --git a/pkgs/by-name/ja/jam/package.nix b/pkgs/by-name/ja/jam/package.nix
index 65b02a15076b..9fbe6f4c7724 100644
--- a/pkgs/by-name/ja/jam/package.nix
+++ b/pkgs/by-name/ja/jam/package.nix
@@ -49,21 +49,26 @@ stdenv.mkDerivation (finalAttrs: {
     export AR="$AR rc"
   '';
 
-  # When cross-compiling, we need to set the preprocessor macros
-  # OSMAJOR/OSMINOR/OSPLAT to the values from the target platform, not the host
-  # platform. This looks a little ridiculous because the vast majority of build
-  # tools don't embed target-specific information into their binary, but in this
-  # case we behave more like a compiler than a make(1)-alike.
-  postPatch = lib.optionalString (stdenv.hostPlatform != stdenv.targetPlatform) ''
-     cat >>jam.h <<EOF
-     #undef OSMAJOR
-     #undef OSMINOR
-     #undef OSPLAT
-     $(
-       ${pkgsBuildTarget.targetPackages.stdenv.cc}/bin/${pkgsBuildTarget.targetPackages.stdenv.cc.targetPrefix}cc -E -dM jam.h | grep -E '^#define (OSMAJOR|OSMINOR|OSPLAT) '
-      )
-    EOF
-  '';
+  postPatch =
+    ''
+      substituteInPlace jam.h --replace-fail 'ifdef linux' 'ifdef __linux__'
+    ''
+    +
+      # When cross-compiling, we need to set the preprocessor macros
+      # OSMAJOR/OSMINOR/OSPLAT to the values from the target platform, not the host
+      # platform. This looks a little ridiculous because the vast majority of build
+      # tools don't embed target-specific information into their binary, but in this
+      # case we behave more like a compiler than a make(1)-alike.
+      lib.optionalString (stdenv.hostPlatform != stdenv.targetPlatform) ''
+         cat >>jam.h <<EOF
+         #undef OSMAJOR
+         #undef OSMINOR
+         #undef OSPLAT
+         $(
+           ${pkgsBuildTarget.targetPackages.stdenv.cc}/bin/${pkgsBuildTarget.targetPackages.stdenv.cc.targetPrefix}cc -E -dM jam.h | grep -E '^#define (OSMAJOR|OSMINOR|OSPLAT) '
+          )
+        EOF
+      '';
 
   buildPhase = ''
     runHook preBuild
