From: "Orivej Desh" <orivej@gmx.fr>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] musescore: use wrapGAppsHook3 on Linux
Date: Mon, 16 Sep 2024 12:35:38 +0000
Message-ID: <342296.patch.87512e3a053a@nixpkgs.nixlore.dev>
In-Reply-To: <342296@nixpkgs.nixlore.dev>
References: <342296@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/342296/commits/87512e3a053ad5ce849937f1834e24099cf0cb92
X-GitHub-Login: orivej
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Since https://github.com/musescore/MuseScore/pull/13847/commits/685ac998
GTK3 is needed for file dialogs.

Without this MuseScores crashes when I do File -> Open
---
 pkgs/applications/audio/musescore/default.nix | 11 +++++++++++
 1 file changed, 11 insertions(+)

diff --git a/pkgs/applications/audio/musescore/default.nix b/pkgs/applications/audio/musescore/default.nix
index fbfc50a1a684..3777bee0033d 100644
--- a/pkgs/applications/audio/musescore/default.nix
+++ b/pkgs/applications/audio/musescore/default.nix
@@ -3,6 +3,7 @@
 , fetchFromGitHub
 , fetchpatch
 , cmake
+, wrapGAppsHook3
 , wrapQtAppsHook
 , pkg-config
 , ninja
@@ -101,6 +102,10 @@ in stdenv'.mkDerivation (finalAttrs: {
     qttools
     pkg-config
     ninja
+  ] ++ lib.optionals stdenv.isLinux [
+    # Since https://github.com/musescore/MuseScore/pull/13847/commits/685ac998
+    # GTK3 is needed for file dialogs.
+    wrapGAppsHook3
   ];
 
   buildInputs = [
@@ -140,6 +145,12 @@ in stdenv'.mkDerivation (finalAttrs: {
     ln -s $out/Applications/mscore.app/Contents/MacOS/mscore $out/bin/mscore
   '';
 
+  # Move gapps wrapper args to qt wrapper args to make a single wrapper (#78792).
+  dontWrapGApps = stdenv.isLinux;
+  preFixup = lib.optionalString stdenv.isLinux ''
+    qtWrapperArgs+=("''${gappsWrapperArgs[@]}")
+  '';
+
   # Don't run bundled upstreams tests, as they require a running X window system.
   doCheck = false;
 
