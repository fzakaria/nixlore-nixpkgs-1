From: "fumnanya" <fmowete@outlook.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/4] yaak: fix nix run
Date: Sun, 13 Jul 2025 18:21:31 +0000
Message-ID: <424876.patch.802cca5376ce@nixpkgs.nixlore.dev>
In-Reply-To: <424876@nixpkgs.nixlore.dev>
References: <424876@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/424876/commits/802cca5376ceb1410f828150c769c381ac7f9f23
X-GitHub-Login: dibenzepin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/ya/yaak/package.nix | 16 +++++++++++++---
 1 file changed, 13 insertions(+), 3 deletions(-)

diff --git a/pkgs/by-name/ya/yaak/package.nix b/pkgs/by-name/ya/yaak/package.nix
index d5fb84a8348d..b18a33c6f82d 100644
--- a/pkgs/by-name/ya/yaak/package.nix
+++ b/pkgs/by-name/ya/yaak/package.nix
@@ -104,7 +104,14 @@ rustPlatform.buildRustPackage (finalAttrs: {
 
   preInstall = "pushd src-tauri";
 
-  postInstall = "popd";
+  postInstall =
+    lib.optionalString stdenv.hostPlatform.isDarwin ''
+      mkdir $out/bin
+      makeWrapper $out/Applications/Yaak.app/Contents/MacOS/yaak-app $out/bin/yaak-app
+    ''
+    + ''
+      popd
+    '';
 
   postFixup = lib.optionalString stdenv.hostPlatform.isLinux ''
     wrapProgram $out/bin/yaak-app \
@@ -119,8 +126,11 @@ rustPlatform.buildRustPackage (finalAttrs: {
     homepage = "https://yaak.app/";
     changelog = "https://github.com/mountain-loop/yaak/releases/tag/v${finalAttrs.version}";
     license = lib.licenses.mit;
-    maintainers = with lib.maintainers; [ redyf ];
-    mainProgram = "yaak";
+    maintainers = with lib.maintainers; [
+      redyf
+      dibenzepin
+    ];
+    mainProgram = "yaak-app";
     platforms = [
       "x86_64-linux"
       "aarch64-linux"
