From: "Weijia Wang" <9713184+wegank@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] previewqt: add darwin support
Date: Fri, 14 Feb 2025 10:02:16 +0000
Message-ID: <382000.patch.f288aa40f8d5@nixpkgs.nixlore.dev>
In-Reply-To: <382000@nixpkgs.nixlore.dev>
References: <382000@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/382000/commits/f288aa40f8d5a9bf1c8acc2fd77ab86d8d7075e5
X-GitHub-Login: wegank
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/pr/previewqt/package.nix | 8 +++++++-
 1 file changed, 7 insertions(+), 1 deletion(-)

diff --git a/pkgs/by-name/pr/previewqt/package.nix b/pkgs/by-name/pr/previewqt/package.nix
index d2d9187a10a9..555dc9e44ce4 100644
--- a/pkgs/by-name/pr/previewqt/package.nix
+++ b/pkgs/by-name/pr/previewqt/package.nix
@@ -57,6 +57,12 @@ stdenv.mkDerivation (finalAttrs: {
 
   strictDeps = true;
 
+  postInstall = lib.optionalString stdenv.hostPlatform.isDarwin ''
+    mkdir -p $out/Applications
+    mv $out/bin/previewqt.app $out/Applications
+    makeWrapper $out/{Applications/previewqt.app/Contents/MacOS,bin}/previewqt
+  '';
+
   meta = {
     homepage = "https://previewqt.org/";
     description = "Qt-based file previewer";
@@ -93,6 +99,6 @@ stdenv.mkDerivation (finalAttrs: {
     license = lib.licenses.gpl2Plus;
     mainProgram = "previewqt";
     maintainers = with lib.maintainers; [ ];
-    platforms = lib.platforms.linux;
+    platforms = lib.platforms.unix;
   };
 })
