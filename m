From: "Pratham Patel" <prathampatel@thefossguy.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] cosmic-files: fix tests involving io-uring
Date: Mon, 19 May 2025 05:42:14 +0000
Message-ID: <408602.patch.e3caaae858fb@nixpkgs.nixlore.dev>
In-Reply-To: <408602@nixpkgs.nixlore.dev>
References: <408602@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/408602/commits/e3caaae858fb6b558593ef5963c307463fcd0010
X-GitHub-Login: thefossguy
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Upstream added some commits that now allow disabling io-uring. Backport
those patches and disable io-uring in tests for `cosmic-files`.
---
 pkgs/by-name/co/cosmic-files/package.nix | 25 ++++++++++++------------
 1 file changed, 13 insertions(+), 12 deletions(-)

diff --git a/pkgs/by-name/co/cosmic-files/package.nix b/pkgs/by-name/co/cosmic-files/package.nix
index e3e3514eed80..fa4016d76173 100644
--- a/pkgs/by-name/co/cosmic-files/package.nix
+++ b/pkgs/by-name/co/cosmic-files/package.nix
@@ -2,9 +2,12 @@
   lib,
   stdenv,
   fetchFromGitHub,
+  fetchpatch,
   rustPlatform,
   just,
   libcosmicAppHook,
+  jq,
+  gnused,
   glib,
   nix-update-script,
   nixosTests,
@@ -23,7 +26,13 @@ rustPlatform.buildRustPackage (finalAttrs: {
   };
 
   useFetchCargoVendor = true;
-  cargoHash = "sha256-7AOdSk9XIXFCDyCus3XgOK3ZBVa4CvX+NFM0jHf7Wbs=";
+  cargoHash = "sha256-5W6HF/dvZ7mQjodOoOt+GCw2lMg5qV5cH9zbdEyMBls=";
+  cargoPatches = [
+    (fetchpatch {
+      url = "https://github.com/pop-os/cosmic-files/commit/e740cf4968f227a48d12ca9e12f8ae7888d4a6ed.patch";
+      hash = "sha256-juETvT/s7qZewcEdmn0/ysGqJ63FQ3JX5m3MYzo6idQ=";
+    })
+  ];
 
   env = {
     VERGEN_GIT_COMMIT_DATE = "2025-04-22";
@@ -33,6 +42,8 @@ rustPlatform.buildRustPackage (finalAttrs: {
   nativeBuildInputs = [
     just
     libcosmicAppHook
+    jq
+    gnused
   ];
 
   buildInputs = [ glib ];
@@ -73,17 +84,7 @@ rustPlatform.buildRustPackage (finalAttrs: {
 
     defaultCargoTestFlags="$cargoTestFlags"
 
-    # Some tests with the `compio` runtime expect io_uring support but that
-    # is disabled in the Nix sandbox and the tests fail because they can't
-    # run in the sandbox. Ideally, the `compio` crate should fallback to a
-    # non-io_uring runtime but for some reason, that doesn't happen.
-    cargoTestFlags="$defaultCargoTestFlags --package cosmic-files -- \
-      --skip operation::tests::copy_dir_to_same_location \
-      --skip operation::tests::copy_file_to_same_location \
-      --skip operation::tests::copy_file_with_diff_name_to_diff_dir \
-      --skip operation::tests::copy_file_with_extension_to_same_loc \
-      --skip operation::tests::copy_to_diff_dir_doesnt_dupe_files \
-      --skip operation::tests::copying_file_multiple_times_to_same_location"
+    cargoTestFlags="$defaultCargoTestFlags --package cosmic-files --no-default-features --features $(cargo metadata --no-deps --format-version 1 | jq --raw-output '.packages[] | select(.name == "cosmic-files") | .features.default | join(",")' | sed -e 's/io-uring,//')"
     runHook cargoCheckHook
 
     cargoTestFlags="$defaultCargoTestFlags --package cosmic-files-applet"
