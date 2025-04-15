From: "emaryn" <emaryn@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] aonsoku: 0.8.3 -> 0.9.1
Date: Tue, 15 Apr 2025 00:18:25 +0000
Message-ID: <398721.patch.fc4e3c3a8736@nixpkgs.nixlore.dev>
In-Reply-To: <398721@nixpkgs.nixlore.dev>
References: <398721@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/398721/commits/fc4e3c3a873639bf30b668774997c9c45ae8866a
X-GitHub-Login: ghost
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/ao/aonsoku/package.nix          | 19 ++++++++-----------
 pkgs/by-name/ao/aonsoku/remove_updater.patch |  7 -------
 2 files changed, 8 insertions(+), 18 deletions(-)

diff --git a/pkgs/by-name/ao/aonsoku/package.nix b/pkgs/by-name/ao/aonsoku/package.nix
index efa56fbef48d..c2ab26c2dbf7 100644
--- a/pkgs/by-name/ao/aonsoku/package.nix
+++ b/pkgs/by-name/ao/aonsoku/package.nix
@@ -2,14 +2,11 @@
   lib,
   fetchFromGitHub,
   rustPlatform,
-
   cargo-tauri,
   nodejs,
-  pnpm,
-
+  pnpm_8,
   pkg-config,
   wrapGAppsHook3,
-
   openssl,
   libsoup_2_4,
   webkitgtk_4_1,
@@ -19,32 +16,32 @@
 
 rustPlatform.buildRustPackage (finalAttrs: {
   pname = "aonsoku";
-  version = "0.8.3";
+  version = "0.9.1";
 
   src = fetchFromGitHub {
     owner = "victoralvesf";
     repo = "aonsoku";
     tag = "v${finalAttrs.version}";
-    hash = "sha256-A1U1ubprwYJvyqTe5gVYTo8687sfP/76GfA+2EmtoCo=";
+    hash = "sha256-qlc7P222e6prYG30iVTAZhP772za3H7gVszfWvOr2NM=";
   };
 
-  pnpmDeps = pnpm.fetchDeps {
+  # lockfileVersion: '6.0' need old pnpm
+  pnpmDeps = pnpm_8.fetchDeps {
     inherit (finalAttrs) pname version src;
-    hash = "sha256-BMEBJRycmOgsI1loTPTNY1dVOJ0HTCnzg0QyNAzZMn4=";
+    hash = "sha256-h1rcM+H2c0lk7bpGeQT5ue9bQIggrCFHkj4o7KxnH08=";
   };
 
   cargoRoot = "src-tauri";
   buildAndTestSubdir = finalAttrs.cargoRoot;
   useFetchCargoVendor = true;
-  cargoHash = "sha256-yuKaf05bQFah3MTC0eF82pMmTJrllWfUKX3SdIWbPjM=";
+  cargoHash = "sha256-8UtfL8iB1XKP31GT9Ok5hIQSobQTm681uiluG+IhK/s=";
 
   patches = [ ./remove_updater.patch ];
 
   nativeBuildInputs = [
     nodejs
-    pnpm.configHook
+    pnpm_8.configHook
     cargo-tauri.hook
-
     pkg-config
     wrapGAppsHook3
   ];
diff --git a/pkgs/by-name/ao/aonsoku/remove_updater.patch b/pkgs/by-name/ao/aonsoku/remove_updater.patch
index 8f3ac85b61dd..8145cf552b63 100644
--- a/pkgs/by-name/ao/aonsoku/remove_updater.patch
+++ b/pkgs/by-name/ao/aonsoku/remove_updater.patch
@@ -37,10 +37,3 @@ index 3afc5f6..19785e5 100644
    "app": {
      "withGlobalTauri": true,
      "security": {
-@@ -56,4 +47,4 @@
-       }
-     ]
-   }
--}
-\ No newline at end of file
-+}
