From: "leiserfg" <leiserfg@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] Copy nerdfont to avoid fc-match heuristic on mac
Date: Wed, 28 Aug 2024 21:17:39 +0000
Message-ID: <338033.patch.0c3d12a3e5d4@nixpkgs.nixlore.dev>
In-Reply-To: <338033@nixpkgs.nixlore.dev>
References: <338033@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/338033/commits/0c3d12a3e5d4077cf7fee84fcb177237ee8daddf
X-GitHub-Login: leiserfg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/applications/terminal-emulators/kitty/default.nix | 6 +++++-
 1 file changed, 5 insertions(+), 1 deletion(-)

diff --git a/pkgs/applications/terminal-emulators/kitty/default.nix b/pkgs/applications/terminal-emulators/kitty/default.nix
index 7ccaf0307bde..53cc4af262b4 100644
--- a/pkgs/applications/terminal-emulators/kitty/default.nix
+++ b/pkgs/applications/terminal-emulators/kitty/default.nix
@@ -83,7 +83,6 @@ buildPythonApplication rec {
     sphinx-inline-tabs
     go
     fontconfig
-    (nerdfonts.override {fonts = ["NerdFontsSymbolsOnly"];})
   ] ++ lib.optionals stdenv.isDarwin [
     imagemagick
     libicns  # For the png2icns tool.
@@ -132,6 +131,11 @@ buildPythonApplication rec {
     '';
   in ''
     runHook preBuild
+
+    # Add the font by hand because fontconfig does not finds it in darwin
+    mkdir ./fonts/
+    cp "${(nerdfonts.override {fonts = ["NerdFontsSymbolsOnly"];})}/share/fonts/truetype/NerdFonts/SymbolsNerdFontMono-Regular.ttf" ./fonts/
+
     ${ lib.optionalString (stdenv.isDarwin && stdenv.isx86_64) "export MACOSX_DEPLOYMENT_TARGET=11" }
     ${if stdenv.isDarwin then ''
       ${python.pythonOnBuildForHost.interpreter} setup.py build ${darwinOptions}
