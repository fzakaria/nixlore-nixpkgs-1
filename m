From: "Philip Taron" <philip.taron@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 21/25] Avoid top-level `with ...;` in pkgs/tools/graphics/escrotum/default.nix
Date: Tue, 26 Mar 2024 19:01:27 +0000
Message-ID: <299278.patch.fabd839e9127@nixpkgs.nixlore.dev>
In-Reply-To: <299278@nixpkgs.nixlore.dev>
References: <299278@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/299278/commits/fabd839e9127f123140412f7e66ba1f62a2c9317
X-GitHub-Login: philiptaron
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/tools/graphics/escrotum/default.nix | 23 ++++++++++++++++++++---
 1 file changed, 20 insertions(+), 3 deletions(-)

diff --git a/pkgs/tools/graphics/escrotum/default.nix b/pkgs/tools/graphics/escrotum/default.nix
index c2e5a7ec9a71..3495f6ee7921 100644
--- a/pkgs/tools/graphics/escrotum/default.nix
+++ b/pkgs/tools/graphics/escrotum/default.nix
@@ -6,7 +6,24 @@
 , wrapGAppsHook
 }:
 
-with python3Packages; buildPythonApplication {
+let
+  inherit (lib)
+    licenses
+    maintainers
+    makeBinPath
+    platforms
+    ;
+
+  inherit (python3Packages)
+    buildPythonApplication
+    numpy
+    pycairo
+    pygobject3
+    xcffib
+    ;
+in
+
+buildPythonApplication {
   pname = "escrotum";
   version = "unstable-2020-12-07";
 
@@ -34,14 +51,14 @@ with python3Packages; buildPythonApplication {
 
   outputs = [ "out" "man" ];
 
-  makeWrapperArgs = ["--prefix PATH : ${lib.makeBinPath [ ffmpeg-full ]}"];
+  makeWrapperArgs = ["--prefix PATH : ${makeBinPath [ ffmpeg-full ]}"];
 
   postInstall = ''
     mkdir -p $man/share/man/man1
     cp man/escrotum.1 $man/share/man/man1/
   '';
 
-  meta = with lib; {
+  meta = {
     homepage = "https://github.com/Roger/escrotum";
     description = "Linux screen capture using pygtk, inspired by scrot";
     platforms = platforms.linux;
