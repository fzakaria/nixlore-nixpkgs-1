From: "david" <davidmrpr@proton.me>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] dolphin-emu: get gtk dialogs working
Date: Tue, 01 Jul 2025 19:18:47 +0000
Message-ID: <421589.patch.3938d1ea8e86@nixpkgs.nixlore.dev>
In-Reply-To: <421589@nixpkgs.nixlore.dev>
References: <421589@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/421589/commits/3938d1ea8e8696b031d7162ec6b9737b58ffbe87
X-GitHub-Login: 0david0mp
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/do/dolphin-emu/package.nix | 8 ++++++++
 1 file changed, 8 insertions(+)

diff --git a/pkgs/by-name/do/dolphin-emu/package.nix b/pkgs/by-name/do/dolphin-emu/package.nix
index bad3ecbae5f6..725d024b52ab 100644
--- a/pkgs/by-name/do/dolphin-emu/package.nix
+++ b/pkgs/by-name/do/dolphin-emu/package.nix
@@ -7,6 +7,7 @@
   cmake,
   pkg-config,
   qt6,
+  wrapGAppsHook3,
   # darwin-only
   xcbuild,
 
@@ -77,6 +78,7 @@ stdenv.mkDerivation (finalAttrs: {
       cmake
       pkg-config
       qt6.wrapQtAppsHook
+      wrapGAppsHook3
     ]
     ++ lib.optionals stdenv.hostPlatform.isDarwin [
       xcbuild # for plutil
@@ -169,6 +171,12 @@ stdenv.mkDerivation (finalAttrs: {
       ln -s $out/Applications/Dolphin.app/Contents/MacOS/Dolphin $out/bin
     '';
 
+  dontWrapGApps = true;
+
+  preFixup = ''
+    qtWrapperArgs+=("''${gappsWrapperArgs[@]}")
+  '';
+
   passthru = {
     tests = {
       version = testers.testVersion {
