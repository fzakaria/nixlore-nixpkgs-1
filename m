From: "Niklas Mohrin" <dev@niklasmohrin.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] musescore: Add wrapGAppsHook3
Date: Wed, 11 Sep 2024 16:58:55 +0000
Message-ID: <341222.patch.d961443de7de@nixpkgs.nixlore.dev>
In-Reply-To: <341222@nixpkgs.nixlore.dev>
References: <341222@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/341222/commits/d961443de7de23d1535c42b7b3514d1849fa03b1
X-GitHub-Login: niklasmohrin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/applications/audio/musescore/default.nix | 8 ++++++++
 1 file changed, 8 insertions(+)

diff --git a/pkgs/applications/audio/musescore/default.nix b/pkgs/applications/audio/musescore/default.nix
index fbfc50a1a684..cfb50546b705 100644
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
@@ -95,7 +96,14 @@ in stdenv'.mkDerivation (finalAttrs: {
     "--set-default QT_QPA_PLATFORM xcb"
   ];
 
+  preFixup = ''
+    qtWrapperArgs+=("''${gappsWrapperArgs[@]}")
+  '';
+
+  dontWrapGApps = true;
+
   nativeBuildInputs = [
+    wrapGAppsHook3
     wrapQtAppsHook
     cmake
     qttools
