From: =?utf-8?q?=C3=A9clairevoyant?= <848000+eclairevoyant@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 4/4] flameshot: add flag for wlr support
Date: Mon, 15 Jul 2024 00:46:47 +0000
Message-ID: <327228.patch.0f4326b2f17d@nixpkgs.nixlore.dev>
In-Reply-To: <327228@nixpkgs.nixlore.dev>
References: <327228@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/327228/commits/0f4326b2f17d0a470f72ef9f0791dfd5dd93ab4f
X-GitHub-Login: eclairevoyant
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/fl/flameshot/package.nix | 14 ++++++++++++++
 1 file changed, 14 insertions(+)

diff --git a/pkgs/by-name/fl/flameshot/package.nix b/pkgs/by-name/fl/flameshot/package.nix
index 233a9e314f02..bb7137fb48bc 100644
--- a/pkgs/by-name/fl/flameshot/package.nix
+++ b/pkgs/by-name/fl/flameshot/package.nix
@@ -5,10 +5,14 @@
 , cmake
 , nix-update-script
 , fetchpatch
+, grim
+, makeBinaryWrapper
+, enableWlrSupport ? false
 }:
 
 stdenv.mkDerivation {
   pname = "flameshot";
+  # wlr screenshotting is currently only available on unstable version (>12.1.0)
   version = "12.1.0-unstable-2024-07-02";
 
   src = fetchFromGitHub {
@@ -36,6 +40,7 @@ stdenv.mkDerivation {
 
   cmakeFlags = [
     (lib.cmakeBool "USE_WAYLAND_CLIPBOARD" true)
+    (lib.cmakeBool "USE_WAYLAND_GRIM" enableWlrSupport)
   ];
 
   nativeBuildInputs = [
@@ -43,6 +48,7 @@ stdenv.mkDerivation {
     libsForQt5.qttools
     libsForQt5.qtsvg
     libsForQt5.wrapQtAppsHook
+    makeBinaryWrapper
   ];
 
   buildInputs = [
@@ -50,6 +56,14 @@ stdenv.mkDerivation {
     libsForQt5.kguiaddons
   ];
 
+  dontWrapQtApps = true;
+
+  postFixup = ''
+    wrapProgram $out/bin/flameshot \
+      ${lib.optionalString enableWlrSupport "--prefix PATH : ${lib.makeBinPath [ grim ]}"} \
+      ''${qtWrapperArgs[@]}
+  '';
+
   meta = with lib; {
     description = "Powerful yet simple to use screenshot software";
     homepage = "https://github.com/flameshot-org/flameshot";
