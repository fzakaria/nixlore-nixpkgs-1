From: "damccull" <401104+damccull@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/4] filebot: refactor add more dependencies the program wants
Date: Sat, 28 Sep 2024 11:05:20 +0000
Message-ID: <345071.patch.b504bd67948d@nixpkgs.nixlore.dev>
In-Reply-To: <345071@nixpkgs.nixlore.dev>
References: <345071@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/345071/commits/b504bd67948d28e1b9642cd376969ae40ffec368
X-GitHub-Login: damccull
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/fi/filebot/package.nix | 19 ++++++++++++++++++-
 1 file changed, 18 insertions(+), 1 deletion(-)

diff --git a/pkgs/by-name/fi/filebot/package.nix b/pkgs/by-name/fi/filebot/package.nix
index 196ec06c8606..904719c79616 100644
--- a/pkgs/by-name/fi/filebot/package.nix
+++ b/pkgs/by-name/fi/filebot/package.nix
@@ -3,6 +3,7 @@
   stdenv,
   fetchurl,
   coreutils,
+  chromaprint,
   openjdk17,
   makeWrapper,
   autoPatchelfHook,
@@ -14,6 +15,10 @@
   glib,
   genericUpdater,
   writeShellScript,
+  openjfx,
+  p7zip,
+  unrar,
+  zenity,
 }:
 
 let
@@ -36,6 +41,7 @@ stdenv.mkDerivation (finalAttrs: {
   nativeBuildInputs = [
     makeWrapper
     autoPatchelfHook
+    zenity
   ];
 
   buildInputs = [
@@ -45,6 +51,7 @@ stdenv.mkDerivation (finalAttrs: {
     curlWithGnuTls
     libmms
     glib
+    zenity
   ];
 
   postPatch = ''
@@ -63,7 +70,17 @@ stdenv.mkDerivation (finalAttrs: {
       --replace '$FILEBOT_HOME/data/.license' '$APP_DATA/.license' \
       --replace '-jar "$FILEBOT_HOME/jar/filebot.jar"' '-Dcom.googlecode.lanterna.terminal.UnixTerminal.sttyCommand=${coreutils}/bin/stty -jar "$FILEBOT_HOME/jar/filebot.jar"'
     wrapProgram $out/opt/filebot.sh \
-      --prefix PATH : ${lib.makeBinPath [ openjdk17 ]}
+      --prefix PATH : ${
+        lib.makeBinPath [
+          chromaprint
+          libmediainfo
+          openjdk17
+          openjfx
+          p7zip
+          unrar
+          zenity
+        ]
+      }
     # Expose the binary in bin to make runnable.
     ln -s $out/opt/filebot.sh $out/bin/filebot
   '';
