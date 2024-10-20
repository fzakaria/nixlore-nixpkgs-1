From: "TomaSajt" <62384384+TomaSajt@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/3] surrealist: use simplify overriding logic for cargo-tauri_2.hook
Date: Sun, 20 Oct 2024 11:18:57 +0000
Message-ID: <350002.patch.0bf661a12910@nixpkgs.nixlore.dev>
In-Reply-To: <350002@nixpkgs.nixlore.dev>
References: <350002@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/350002/commits/0bf661a129107508a63d4e63f782c68e1d833305
X-GitHub-Login: TomaSajt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/ca/cargo-tauri/package.nix | 31 +++++++++++++------------
 pkgs/by-name/su/surrealist/package.nix  |  2 +-
 2 files changed, 17 insertions(+), 16 deletions(-)

diff --git a/pkgs/by-name/ca/cargo-tauri/package.nix b/pkgs/by-name/ca/cargo-tauri/package.nix
index 0c04b94ca11a..c0f51dc6eab9 100644
--- a/pkgs/by-name/ca/cargo-tauri/package.nix
+++ b/pkgs/by-name/ca/cargo-tauri/package.nix
@@ -48,21 +48,6 @@ let
         ]
       );
 
-    meta = {
-      description = "Build smaller, faster, and more secure desktop applications with a web frontend";
-      homepage = "https://tauri.app/";
-      changelog = "https://github.com/tauri-apps/tauri/releases/tag/tauri-v${version}";
-      license = with lib.licenses; [
-        asl20 # or
-        mit
-      ];
-      maintainers = with lib.maintainers; [
-        dit7ya
-        getchoo
-        happysalada
-      ];
-      mainProgram = "cargo-tauri";
-    };
   };
 in
 
@@ -77,5 +62,21 @@ cargo-tauri.overrideAttrs (
         setupHooks = callPackage ./test-app.nix { cargo-tauri = finalAttrs.finalPackage; };
       };
     };
+
+    meta = {
+      description = "Build smaller, faster, and more secure desktop applications with a web frontend";
+      homepage = "https://tauri.app/";
+      changelog = "https://github.com/tauri-apps/tauri/releases/tag/tauri-v${finalAttrs.version}";
+      license = with lib.licenses; [
+        asl20 # or
+        mit
+      ];
+      maintainers = with lib.maintainers; [
+        dit7ya
+        getchoo
+        happysalada
+      ];
+      mainProgram = "cargo-tauri";
+    };
   }
 )
diff --git a/pkgs/by-name/su/surrealist/package.nix b/pkgs/by-name/su/surrealist/package.nix
index 82d872ea1f7b..62e3bd5b87e6 100644
--- a/pkgs/by-name/su/surrealist/package.nix
+++ b/pkgs/by-name/su/surrealist/package.nix
@@ -90,7 +90,7 @@ in stdenv.mkDerivation (finalAttrs: {
 
   nativeBuildInputs = [
     cargo
-    (cargo-tauri.hook.override { cargo-tauri = cargo-tauri_2; })
+    cargo-tauri_2.hook
     gobject-introspection
     makeBinaryWrapper
     nodejs
