From: "TomaSajt" <62384384+TomaSajt@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 093/100] rquickshare: clean up dependencies, don't use applyPatches
Date: Sun, 25 May 2025 10:01:23 +0000
Message-ID: <410753.patch.afb42377cb5b@nixpkgs.nixlore.dev>
In-Reply-To: <410753@nixpkgs.nixlore.dev>
References: <410753@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/410753/commits/afb42377cb5b865a6e4fd22560cb02472c2639e1
X-GitHub-Login: felixsinger
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

(cherry picked from commit 8a5a277122b66a4f9853ec459372b5256cc3832c)
---
 pkgs/by-name/rq/rquickshare/package.nix | 64 ++++++++++++-------------
 1 file changed, 32 insertions(+), 32 deletions(-)

diff --git a/pkgs/by-name/rq/rquickshare/package.nix b/pkgs/by-name/rq/rquickshare/package.nix
index 6f30e1309874..0c4f9ac5edf2 100644
--- a/pkgs/by-name/rq/rquickshare/package.nix
+++ b/pkgs/by-name/rq/rquickshare/package.nix
@@ -3,7 +3,6 @@
   cargo-tauri,
   cargo-tauri_1,
   fetchFromGitHub,
-  applyPatches,
   glib-networking,
   libayatana-appindicator,
   libsoup_2_4,
@@ -11,7 +10,6 @@
   nix-update,
   nodejs,
   openssl,
-  perl,
   pkg-config,
   pnpm_9,
   protobuf,
@@ -42,16 +40,15 @@ rustPlatform.buildRustPackage rec {
   pname = "rquickshare" + (app-type-either "" "-legacy");
   version = "0.11.5";
 
-  src = applyPatches {
-    src = fetchFromGitHub {
-      owner = "Martichou";
-      repo = "rquickshare";
-      tag = "v${version}";
-      hash = "sha256-DZdzk0wqKhVa51PgQf8UsAY6EbGKvRIGru71Z8rvrwA=";
-    };
-    patches = [ ./fix-pnpm-outdated-lockfile.patch ];
+  src = fetchFromGitHub {
+    owner = "Martichou";
+    repo = "rquickshare";
+    tag = "v${version}";
+    hash = "sha256-DZdzk0wqKhVa51PgQf8UsAY6EbGKvRIGru71Z8rvrwA=";
   };
 
+  patches = [ ./fix-pnpm-outdated-lockfile.patch ];
+
   # from https://github.com/NixOS/nixpkgs/blob/04e40bca2a68d7ca85f1c47f00598abb062a8b12/pkgs/by-name/ca/cargo-tauri/test-app.nix#L23-L26
   postPatch = lib.optionalString stdenv.hostPlatform.isLinux ''
     substituteInPlace $cargoDepsCopy/libappindicator-sys-*/src/lib.rs \
@@ -60,9 +57,13 @@ rustPlatform.buildRustPackage rec {
 
   pnpmRoot = "app/${app-type}";
   pnpmDeps = pnpm_9.fetchDeps {
-    inherit pname version src;
-
-    sourceRoot = "${src.name}/app/${app-type}";
+    inherit
+      pname
+      version
+      src
+      patches
+      ;
+    postPatch = "cd ${pnpmRoot}";
     hash = app-type-either "sha256-V46V/VPwCKEe3sAp8zK0UUU5YigqgYh1GIOorqIAiNE=" "sha256-8QRigYNtxirXidFFnTzA6rP0+L64M/iakPqe2lZKegs=";
   };
 
@@ -83,31 +84,30 @@ rustPlatform.buildRustPackage rec {
       nodejs
       pnpm_9.configHook
 
-      # Make sure we can find our libraries
-      perl
-      pkg-config
       protobuf
     ]
     ++ lib.optionals stdenv.hostPlatform.isLinux [
+      pkg-config
       wrapGAppsHook4
     ];
 
-  buildInputs =
-    [ openssl ]
-    ++ lib.optionals stdenv.hostPlatform.isLinux (
-      [
-        glib-networking
-        libayatana-appindicator
-      ]
-      ++ lib.optionals (app-type == "main") [
-        webkitgtk_4_1
-        libsoup_3
-      ]
-      ++ lib.optionals (app-type == "legacy") [
-        webkitgtk_4_0
-        libsoup_2_4
-      ]
-    );
+  buildInputs = lib.optionals stdenv.hostPlatform.isLinux (
+    [
+      glib-networking
+      libayatana-appindicator
+      openssl
+    ]
+    ++ lib.optionals (app-type == "main") [
+      libsoup_3
+      webkitgtk_4_1
+    ]
+    ++ lib.optionals (app-type == "legacy") [
+      libsoup_2_4
+      webkitgtk_4_0
+    ]
+  );
+
+  env.OPENSSL_NO_VENDOR = 1;
 
   passthru =
     # Don't set an update script for the legacy version
