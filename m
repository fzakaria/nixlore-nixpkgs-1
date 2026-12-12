From: "Marc-Alexis-com" <149798617+marc-alexis-com@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] obsidian: fix font picker on Linux
Date: Sat, 12 Dec 2026 16:03:29 +0000
Message-ID: <601411.patch.60d647bb801e@nixpkgs.nixlore.dev>
In-Reply-To: <601411@nixpkgs.nixlore.dev>
References: <601411@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/601411/commits/60d647bb801eb36f0a09c42952e4460d6ce89007
X-GitHub-Login: marc-alexis-com
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Assisted-by: Claude Code (claude-opus-5-5)
---
 pkgs/by-name/ob/obsidian/package.nix | 11 +++++++++++
 1 file changed, 11 insertions(+)

diff --git a/pkgs/by-name/ob/obsidian/package.nix b/pkgs/by-name/ob/obsidian/package.nix
index f48d06fdad22..157cb198ab71 100644
--- a/pkgs/by-name/ob/obsidian/package.nix
+++ b/pkgs/by-name/ob/obsidian/package.nix
@@ -2,6 +2,7 @@
   stdenv,
   fetchurl,
   lib,
+  fontconfig,
   makeWrapper,
   electron_43, # TODO: remove when electron 43 is eol; check whether nixos/nixpkgs#594743 regresses
   makeDesktopItem,
@@ -88,6 +89,11 @@ let
       imagemagick
       asar
     ];
+    # For the native get-fonts module inside app.asar, see installPhase.
+    buildInputs = [
+      stdenv.cc.cc.lib
+      fontconfig
+    ];
     installPhase = ''
       runHook preInstall
       mkdir -p $out/bin
@@ -98,6 +104,11 @@ let
       asar extract resources/app.asar app-src
       substituteInPlace app-src/main.js \
         --replace-fail "supportFetchAPI: true," "supportFetchAPI: true, corsEnabled: true,"
+      # The font picker lists system fonts through a native module that links
+      # libstdc++ and libfontconfig. Being packed in app.asar, it is out of reach
+      # of the fixup phase: without patching it fails to load and Obsidian
+      # silently falls back to a fixed list of Windows and macOS font names.
+      autoPatchelf app-src/node_modules/get-fonts
       asar pack app-src resources/app.asar
 
       makeWrapper ${electron_43}/bin/electron $out/bin/obsidian \
