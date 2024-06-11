From: "seth" <getchoo@tuta.io>
To: nixpkgs@nixlore.dev
Subject: [PATCH 7/8] flatpak: use `nixos-icons` for validate-icon test
Date: Tue, 11 Jun 2024 23:33:25 +0000
Message-ID: <319161.patch.85338a0427bb@nixpkgs.nixlore.dev>
In-Reply-To: <319161@nixpkgs.nixlore.dev>
References: <319161@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/319161/commits/85338a0427bb48b47d55e78874f10ee82cbe3e9f
X-GitHub-Login: getchoo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/fl/flatpak/package.nix | 6 +++++-
 1 file changed, 5 insertions(+), 1 deletion(-)

diff --git a/pkgs/by-name/fl/flatpak/package.nix b/pkgs/by-name/fl/flatpak/package.nix
index b130ef4f32c7..afcb3234f0e1 100644
--- a/pkgs/by-name/fl/flatpak/package.nix
+++ b/pkgs/by-name/fl/flatpak/package.nix
@@ -53,6 +53,7 @@
   gsettings-desktop-schemas,
   librsvg,
   nix-update-script,
+  nixos-icons
 }:
 
 stdenv.mkDerivation (finalAttrs: {
@@ -212,7 +213,10 @@ stdenv.mkDerivation (finalAttrs: {
       installedTests = nixosTests.installed-tests.flatpak;
 
       validate-icon = runCommand "test-icon-validation" { } ''
-        ${finalAttrs.finalPackage}/libexec/flatpak-validate-icon --sandbox 512 512 ${../../../applications/audio/zynaddsubfx/ZynLogo.svg} > "$out"
+        ${finalAttrs.finalPackage}/libexec/flatpak-validate-icon \
+          --sandbox 512 512 \
+          "${nixos-icons}/share/icons/hicolor/scalable/apps/nix-snowflake-white.svg" > "$out"
+
         grep format=svg "$out"
       '';
 
