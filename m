From: "Nikolay Korotkiy" <sikmir@disroot.org>
To: nixpkgs@nixlore.dev
Subject: =?utf-8?q?[PATCH_1/1]_qvge:_0.6.3-unstable-2024-04-08_=E2=86=92_0.7.0?=
Date: Thu, 26 Jun 2025 16:24:06 +0000
Message-ID: <420278.patch.f8e8ab711360@nixpkgs.nixlore.dev>
In-Reply-To: <420278@nixpkgs.nixlore.dev>
References: <420278@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/420278/commits/f8e8ab711360c3ecb2ac4d7db15aaf3cdd5f5348
X-GitHub-Login: sikmir
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/qv/qvge/package.nix | 35 +++++++++++++++++++++-----------
 1 file changed, 23 insertions(+), 12 deletions(-)

diff --git a/pkgs/by-name/qv/qvge/package.nix b/pkgs/by-name/qv/qvge/package.nix
index 28f3f99c4946..c52c25debf9e 100644
--- a/pkgs/by-name/qv/qvge/package.nix
+++ b/pkgs/by-name/qv/qvge/package.nix
@@ -7,19 +7,18 @@
   graphviz,
 }:
 
-stdenv.mkDerivation rec {
+stdenv.mkDerivation (finalAttrs: {
   pname = "qvge";
-  version = "0.6.3-unstable-2024-04-08";
+  version = "0.7.0";
 
   src = fetchFromGitHub {
     owner = "ArsMasiuk";
     repo = "qvge";
-    #tag = "v${version}";
-    rev = "5751948358d407673cfda10f52892683be143d42";
-    hash = "sha256-Rh8ahS/9x2aWu4THjLKoog58+yJoCQ6GETaAQTW4Hq8=";
+    tag = "v${finalAttrs.version}";
+    hash = "sha256-011gJobDqNnXFTr/XSXcONxvPlzU7UEwS7CHkz1YMtY=";
   };
 
-  sourceRoot = "${src.name}/src";
+  sourceRoot = "${finalAttrs.src.name}/src";
 
   patches = (
     replaceVars ./set-graphviz-path.patch {
@@ -27,6 +26,11 @@ stdenv.mkDerivation rec {
     }
   );
 
+  postPatch = ''
+    substituteInPlace qvge/linux/qvge.desktop \
+      --replace-warn "Exec=qvgeapp" "Exec=qvge"
+  '';
+
   nativeBuildInputs = [
     libsForQt5.wrapQtAppsHook
     libsForQt5.qmake
@@ -35,12 +39,19 @@ stdenv.mkDerivation rec {
   buildInputs =
     if stdenv.hostPlatform.isDarwin then [ libsForQt5.qtsvg ] else [ libsForQt5.qtx11extras ];
 
-  meta = with lib; {
+  postInstall = lib.optionalString stdenv.hostPlatform.isDarwin ''
+    mkdir -p $out/Applications
+    mv $out/bin/qvge.app $out/Applications
+    ln -s $out/Applications/qvge.app/Contents/MacOS/qvge $out/bin/qvge
+  '';
+
+  meta = {
     description = "Qt Visual Graph Editor";
-    mainProgram = "qvgeapp";
     homepage = "https://github.com/ArsMasiuk/qvge";
-    license = licenses.mit;
-    maintainers = with maintainers; [ sikmir ];
-    platforms = platforms.unix;
+    changelog = "https://github.com/ArsMasiuk/qvge/blob/v${finalAttrs.version}/CHANGES";
+    license = lib.licenses.mit;
+    mainProgram = "qvge";
+    maintainers = with lib.maintainers; [ sikmir ];
+    platforms = lib.platforms.unix;
   };
-}
+})
