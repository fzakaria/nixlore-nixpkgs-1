From: =?utf-8?q?Maciej_Kr=C3=BCger?= <mkg20001@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 5/7] fixup! more editions
Date: Thu, 03 Jul 2025 15:38:28 +0000
Message-ID: <422127.patch.6e7bf8d1e548@nixpkgs.nixlore.dev>
In-Reply-To: <422127@nixpkgs.nixlore.dev>
References: <422127@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/422127/commits/6e7bf8d1e5483a9ae6b1fc0ec2c8d5405b0ce547
X-GitHub-Login: mkg20001
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/co/copyparty/package.nix | 20 +++++++++++++++++---
 1 file changed, 17 insertions(+), 3 deletions(-)

diff --git a/pkgs/by-name/co/copyparty/package.nix b/pkgs/by-name/co/copyparty/package.nix
index 2a79a30b83ee..106cbde48cbf 100644
--- a/pkgs/by-name/co/copyparty/package.nix
+++ b/pkgs/by-name/co/copyparty/package.nix
@@ -6,6 +6,8 @@
   withCfssl ? true,
   cfssl,
   ffmpeg,
+  vips,
+  fftw,
 }:
 
 let
@@ -38,6 +40,12 @@ let
 
 */
 
+/*
+min:
+RUN     apk --no-cache add !pyc \
+            py3-jinja2
+*/
+
 /*
 im:
 RUN     apk --no-cache add !pyc \
@@ -116,15 +124,22 @@ python3Packages.buildPythonApplication rec {
   dependencies = with python3Packages; ([
     jinja2
   ] ++ (optionalsEd "im" [
+    argon2-cffi
     mutagen
   ]) ++ (optionalsEd "ac" [
-    argon2-cffi
     pyzmq
     pillow
+  ]) ++ (optionalsEd "iv" [
+    cffi
+    magic
+  ]) ++ (optionalsEd "dj" [
+    numpy
   ]));
 
   extraPath = (lib.optionals withCfssl [ cfssl ])
-    ++ (optionalsEd "ac" [ ffmpeg ]);
+    ++ (optionalsEd "ac" [ ffmpeg ])
+    ++ (optionalsEd "iv" [ vips /* vips-jxl vips-heif vips-poppler vips-magick */ ])
+    ++ (optionalsEd "dj" [ fftw ]);
 
   makeWrapperArgs = [ "--prefix PATH : ${lib.makeBinPath extraPath}" ];
 
@@ -137,4 +152,3 @@ python3Packages.buildPythonApplication rec {
     ];
   };
 }
-
