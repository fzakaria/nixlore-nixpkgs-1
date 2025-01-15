From: "Niklas Korz" <niklas@niklaskorz.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 4/6] matomo: add updateScript
Date: Wed, 15 Jan 2025 11:17:17 +0000
Message-ID: <374022.patch.1cc9c542bc08@nixpkgs.nixlore.dev>
In-Reply-To: <374022@nixpkgs.nixlore.dev>
References: <374022@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/374022/commits/1cc9c542bc08bf7e1f0eb057e81067125a150f56
X-GitHub-Login: niklaskorz
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/ma/matomo/package.nix | 8 ++++++++
 1 file changed, 8 insertions(+)

diff --git a/pkgs/by-name/ma/matomo/package.nix b/pkgs/by-name/ma/matomo/package.nix
index b63ed013ad5d..395a4272da59 100644
--- a/pkgs/by-name/ma/matomo/package.nix
+++ b/pkgs/by-name/ma/matomo/package.nix
@@ -5,6 +5,7 @@
   makeWrapper,
   php,
   nixosTests,
+  nix-update-script,
 }:
 
 stdenv.mkDerivation (finalAttrs: {
@@ -90,6 +91,12 @@ stdenv.mkDerivation (finalAttrs: {
   '';
 
   passthru = {
+    updateScript = nix-update-script {
+      extraArgs = [
+        "--url"
+        "https://github.com/matomo-org/matomo"
+      ];
+    };
     tests = lib.optionalAttrs stdenv.hostPlatform.isLinux {
       inherit (nixosTests) matomo;
     };
@@ -100,6 +107,7 @@ stdenv.mkDerivation (finalAttrs: {
     mainProgram = "matomo-console";
     license = licenses.gpl3Plus;
     homepage = "https://matomo.org/";
+    changelog = "https://github.com/matomo-org/matomo/releases/tag/${finalAttrs.version}";
     platforms = platforms.all;
     maintainers =
       with maintainers;
