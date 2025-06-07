From: "Fernando Rodrigues" <alpha@sigmasquadron.net>
To: nixpkgs@nixlore.dev
Subject: [PATCH 4/4] mullvad: run all tests and add meta.platforms attribute
Date: Sat, 07 Jun 2025 19:34:48 +0000
Message-ID: <414831.patch.b4bbfb5da330@nixpkgs.nixlore.dev>
In-Reply-To: <414831@nixpkgs.nixlore.dev>
References: <414831@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/414831/commits/b4bbfb5da330b415fd4c8ee90b875a4a5c64638e
X-GitHub-Login: aktaboot
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

These tests now work on the latest version, so we can stop skipping them.

Signed-off-by: Fernando Rodrigues <alpha@sigmasquadron.net>
---
 pkgs/by-name/mu/mullvad/package.nix | 6 +-----
 1 file changed, 1 insertion(+), 5 deletions(-)

diff --git a/pkgs/by-name/mu/mullvad/package.nix b/pkgs/by-name/mu/mullvad/package.nix
index 7af2cf1fe044..abb0d78c5703 100644
--- a/pkgs/by-name/mu/mullvad/package.nix
+++ b/pkgs/by-name/mu/mullvad/package.nix
@@ -63,11 +63,6 @@ rustPlatform.buildRustPackage (finalAttrs: {
       "tunnel-obfuscation"
     ];
 
-  checkFlags = [
-    "--skip=version_check"
-    "--skip=config_resolver::test"
-  ];
-
   nativeBuildInputs = [
     git
     installShellFiles
@@ -112,6 +107,7 @@ rustPlatform.buildRustPackage (finalAttrs: {
     homepage = "https://mullvad.net/";
     changelog = "https://github.com/mullvad/mullvadvpn-app/blob/${finalAttrs.version}/CHANGELOG.md";
     license = lib.licenses.gpl3Only;
+    platforms = lib.platforms.unix;
     maintainers = with lib.maintainers; [
       cole-h
       jackr
