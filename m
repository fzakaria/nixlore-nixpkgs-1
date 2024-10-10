From: "Randy Eckenrode" <randy@largeandhighquality.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 092/100] makeStaticDarwin: drop darwin-portable-libSystem-hook
Date: Thu, 10 Oct 2024 22:38:42 +0000
Message-ID: <347814.patch.66fcbb94e7af@nixpkgs.nixlore.dev>
In-Reply-To: <347814@nixpkgs.nixlore.dev>
References: <347814@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/347814/commits/66fcbb94e7af111946c50e9778fe01ef423df87f
X-GitHub-Login: reckenrode
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

`${stdenv.cc.libc}/lib/libSystem.B.dylib` does not exist and not existed
for as long as I have used nixpkgs. Since `/usr/lib/libSystem.B.dylib`
is already linked via text-based stubs, continue relying on those.
---
 pkgs/stdenv/adapters.nix                 | 11 +----------
 pkgs/stdenv/darwin/portable-libsystem.sh | 12 ------------
 2 files changed, 1 insertion(+), 22 deletions(-)
 delete mode 100644 pkgs/stdenv/darwin/portable-libsystem.sh

diff --git a/pkgs/stdenv/adapters.nix b/pkgs/stdenv/adapters.nix
index 45d87a6d1f83..fab385c9a50c 100644
--- a/pkgs/stdenv/adapters.nix
+++ b/pkgs/stdenv/adapters.nix
@@ -141,16 +141,7 @@ rec {
     (mkDerivationSuper args).overrideAttrs (prevAttrs: {
       NIX_CFLAGS_LINK = toString (prevAttrs.NIX_CFLAGS_LINK or "")
         + lib.optionalString (stdenv.cc.isGNU or false) " -static-libgcc";
-      nativeBuildInputs = (prevAttrs.nativeBuildInputs or [])
-        ++ lib.optionals stdenv.hasCC [
-          (pkgs.buildPackages.makeSetupHook {
-            name = "darwin-portable-libSystem-hook";
-            substitutions = {
-              libsystem = "${stdenv.cc.libc}/lib/libSystem.B.dylib";
-              targetPrefix = stdenv.cc.bintools.targetPrefix;
-            };
-          } ./darwin/portable-libsystem.sh)
-        ];
+      nativeBuildInputs = (prevAttrs.nativeBuildInputs or []);
     }));
   });
 
diff --git a/pkgs/stdenv/darwin/portable-libsystem.sh b/pkgs/stdenv/darwin/portable-libsystem.sh
deleted file mode 100644
index 7608c0a0de26..000000000000
--- a/pkgs/stdenv/darwin/portable-libsystem.sh
+++ /dev/null
@@ -1,12 +0,0 @@
-# Make /nix/store/...-libSystem “portable” for static built binaries.
-# This just rewrites everything in $1/bin to use the
-# /usr/lib/libSystem.B.dylib that is provided on every macOS system.
-
-fixupOutputHooks+=('fixLibsystemRefs $prefix')
-
-fixLibsystemRefs() {
-  if [ -d "$1/bin" ]; then
-      find "$1/bin" -type f -exec \
-        @targetPrefix@install_name_tool -change @libsystem@ /usr/lib/libSystem.B.dylib {} \;
-  fi
-}
