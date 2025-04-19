From: "emaryn" <emaryn@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] contour: 0.5.1.7247 -> 0.6.1.7494
Date: Sat, 19 Apr 2025 23:56:10 +0000
Message-ID: <400200.patch.b6b6f025c9f6@nixpkgs.nixlore.dev>
In-Reply-To: <400200@nixpkgs.nixlore.dev>
References: <400200@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/400200/commits/b6b6f025c9f6be391521b916982a88d77f27821c
X-GitHub-Login: ghost
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Diff: https://github.com/contour-terminal/contour/compare/v0.5.1.7247...v0.6.1.7494

Changelog: https://github.com/contour-terminal/contour/raw/v25.05pre-git/Changelog.md
---
 pkgs/by-name/co/contour/package.nix | 20 +++++++++++---------
 1 file changed, 11 insertions(+), 9 deletions(-)

diff --git a/pkgs/by-name/co/contour/package.nix b/pkgs/by-name/co/contour/package.nix
index 779144322f25..d26ce03f12da 100644
--- a/pkgs/by-name/co/contour/package.nix
+++ b/pkgs/by-name/co/contour/package.nix
@@ -24,17 +24,18 @@
   sigtool,
   nixosTests,
   installShellFiles,
+  reflection-cpp,
 }:
 
-stdenv.mkDerivation (final: {
+stdenv.mkDerivation (finalAttrs: {
   pname = "contour";
-  version = "0.5.1.7247";
+  version = "0.6.1.7494";
 
   src = fetchFromGitHub {
     owner = "contour-terminal";
     repo = "contour";
-    rev = "v${final.version}";
-    hash = "sha256-/vpbyaULemyM3elwaoofvbeeID7jNrmu8X8HlZxWGCk";
+    tag = "v${finalAttrs.version}";
+    hash = "sha256-jgasZhdcJ+UF3VIl8HLcxBayvbA/dkaOG8UtANRgeP4=";
   };
 
   patches = [ ./dont-fix-app-bundle.diff ];
@@ -69,6 +70,7 @@ stdenv.mkDerivation (final: {
       microsoft-gsl
       range-v3
       yaml-cpp
+      reflection-cpp
     ]
     ++ lib.optionals stdenv.hostPlatform.isLinux [ libutempter ]
     ++ lib.optionals stdenv.hostPlatform.isDarwin [
@@ -100,13 +102,13 @@ stdenv.mkDerivation (final: {
 
   passthru.tests.test = nixosTests.terminal-emulators.contour;
 
-  meta = with lib; {
+  meta = {
     description = "Modern C++ Terminal Emulator";
     homepage = "https://github.com/contour-terminal/contour";
-    changelog = "https://github.com/contour-terminal/contour/raw/v${version}/Changelog.md";
-    license = licenses.asl20;
-    maintainers = with maintainers; [ moni ];
-    platforms = platforms.unix;
+    changelog = "https://github.com/contour-terminal/contour/raw/v${finalAttrs.version}/Changelog.md";
+    license = lib.licenses.asl20;
+    maintainers = with lib.maintainers; [ moni ];
+    platforms = lib.platforms.unix;
     mainProgram = "contour";
   };
 })
