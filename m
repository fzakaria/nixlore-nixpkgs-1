From: "Sefa Eyeoglu" <contact@scrumplex.net>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] immich: use our own esbuild
Date: Wed, 07 May 2025 16:57:14 +0000
Message-ID: <404977.patch.d95f6a109bb7@nixpkgs.nixlore.dev>
In-Reply-To: <404977@nixpkgs.nixlore.dev>
References: <404977@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/404977/commits/d95f6a109bb7aeaebe0dde02e7f2831447717627
X-GitHub-Login: Scrumplex
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This fixes aarch64 builds, as the upstream lockfile does not include
binaries for aarch64.

Closes https://github.com/NixOS/nixpkgs/issues/404089

Signed-off-by: Sefa Eyeoglu <contact@scrumplex.net>
---
 pkgs/by-name/im/immich/package.nix | 58 ++++++++++++++++++++++++++++++
 1 file changed, 58 insertions(+)

diff --git a/pkgs/by-name/im/immich/package.nix b/pkgs/by-name/im/immich/package.nix
index 41184f4fb8d1..b393a1cf95dd 100644
--- a/pkgs/by-name/im/immich/package.nix
+++ b/pkgs/by-name/im/immich/package.nix
@@ -31,6 +31,7 @@
   perl,
   pixman,
   vips,
+  buildPackages,
   sourcesJSON ? ./sources.json,
 }:
 let
@@ -38,6 +39,62 @@ let
   sources = lib.importJSON sourcesJSON;
   inherit (sources) version;
 
+  esbuild_0_23 = buildPackages.esbuild.override {
+    buildGoModule =
+      args:
+      buildPackages.buildGoModule (
+        args
+        // rec {
+          version = "0.23.0";
+          src = fetchFromGitHub {
+            owner = "evanw";
+            repo = "esbuild";
+            tag = "v${version}";
+            hash = "sha256-AH4Y5ELPicAdJZY5CBf2byOxTzOyQFRh4XoqRUQiAQw=";
+          };
+          vendorHash = "sha256-+BfxCyg0KkDQpHt/wycy/8CTG6YBA/VJvJFhhzUnSiQ=";
+        }
+      );
+  };
+
+  esbuild_0_25 = buildPackages.esbuild.override {
+    buildGoModule =
+      args:
+      buildPackages.buildGoModule (
+        args
+        // rec {
+          version = "0.25.2";
+          src = fetchFromGitHub {
+            owner = "evanw";
+            repo = "esbuild";
+            tag = "v${version}";
+            hash = "sha256-aDxheDMeQYqCT9XO3In6RbmzmXVchn+bjgf3nL3VE4I=";
+          };
+          vendorHash = "sha256-+BfxCyg0KkDQpHt/wycy/8CTG6YBA/VJvJFhhzUnSiQ=";
+        }
+      );
+  };
+
+  # Immich server does not actually need esbuild, but react-email and vite do.
+  # As esbuild doesn't support passing multiple binaries, we use a custom
+  # "shim", that picks the right version depending on the working directory.
+  # The correct version can be looked up in package-lock.json
+  # TODO: There are numerous other env vars this *could* be based on.
+  esbuildShim = buildPackages.writeShellScriptBin "esbuild" ''
+    echo "nixpkgs: esbuild shim for '$PWD'" >&2
+    case "$PWD" in
+      "/build/server/node_modules/esbuild")
+        exec ${lib.getExe esbuild_0_23} "$@"
+      ;;
+      "/build/server/node_modules/vite/node_modules/esbuild")
+        exec ${lib.getExe esbuild_0_25} "$@"
+        exit 0
+      ;;
+    esac
+    echo "nixpkgs: Couldn't resolve esbuild version for '$PWD'" >&2
+    exit 1
+  '';
+
   buildLock = {
     sources =
       builtins.map
@@ -206,6 +263,7 @@ buildNpmPackage' {
   makeCacheWritable = true;
 
   env.SHARP_FORCE_GLOBAL_LIBVIPS = 1;
+  env.ESBUILD_BINARY_PATH = lib.getExe esbuildShim;
 
   preBuild = ''
     # If exiftool-vendored.pl isn't found, exiftool is searched for on the PATH
