From: "Alyssa Ross" <hi@alyssa.is>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] xdg-desktop-portal: fix cross
Date: Wed, 16 Apr 2025 10:02:37 +0000
Message-ID: <399157.patch.3a57fe001b20@nixpkgs.nixlore.dev>
In-Reply-To: <399157@nixpkgs.nixlore.dev>
References: <399157@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/399157/commits/3a57fe001b205c228cd323804be3461b9725831f
X-GitHub-Login: alyssais
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/libraries/xdg-desktop-portal/default.nix | 7 +++++++
 1 file changed, 7 insertions(+)

diff --git a/pkgs/development/libraries/xdg-desktop-portal/default.nix b/pkgs/development/libraries/xdg-desktop-portal/default.nix
index 1b4ec15a1b93..239cbd16be0f 100644
--- a/pkgs/development/libraries/xdg-desktop-portal/default.nix
+++ b/pkgs/development/libraries/xdg-desktop-portal/default.nix
@@ -76,6 +76,7 @@ stdenv.mkDerivation (finalAttrs: {
 
   nativeBuildInputs = [
     docutils # for rst2man
+    glib
     meson
     ninja
     pkg-config
@@ -169,6 +170,12 @@ stdenv.mkDerivation (finalAttrs: {
     export LD_PRELOAD=${lib.getLib umockdev}/lib/libumockdev-preload.so
   '';
 
+  # We can't disable the installedTests output when doCheck is disabled,
+  # because that produces an infinite recursion.
+  preFixup = lib.optionalString (!finalAttrs.finalPackage.doCheck) ''
+    mkdir $installedTests
+  '';
+
   passthru = {
     tests = {
       installedTests = nixosTests.installed-tests.xdg-desktop-portal;
