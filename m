From: "Dilip" <igoldlip@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] dra-cla: unstable-2024-02-07 -> 0-unstable-2024-06-07
Date: Wed, 17 Jul 2024 15:39:35 +0000
Message-ID: <327949.patch.d99c367e1ecb@nixpkgs.nixlore.dev>
In-Reply-To: <327949@nixpkgs.nixlore.dev>
References: <327949@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/327949/commits/d99c367e1ecb1229b3c53bd65b66b07801e6288e
X-GitHub-Login: idlip
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/applications/video/dra-cla/default.nix | 44 +++++++++++++--------
 1 file changed, 28 insertions(+), 16 deletions(-)

diff --git a/pkgs/applications/video/dra-cla/default.nix b/pkgs/applications/video/dra-cla/default.nix
index 02a4a66be929..452980565a08 100644
--- a/pkgs/applications/video/dra-cla/default.nix
+++ b/pkgs/applications/video/dra-cla/default.nix
@@ -1,26 +1,27 @@
-{ lib
-, stdenvNoCC
-, fetchFromGitHub
-, makeWrapper
-, gnugrep
-, gnused
-, curl
-, mpv
-, aria2
-, ffmpeg
-, fzf
-, openssl
+{
+  lib,
+  stdenvNoCC,
+  fetchFromGitHub,
+  makeWrapper,
+  gnugrep,
+  gnused,
+  curl,
+  mpv,
+  aria2,
+  ffmpeg,
+  fzf,
+  openssl,
 }:
 
 stdenvNoCC.mkDerivation {
   pname = "dra-cla";
-  version = "unstable-2024-02-07";
+  version = "0-unstable-2024-06-07";
 
   src = fetchFromGitHub {
     owner = "CoolnsX";
     repo = "dra-cla";
-    rev = "cf8a90c0c68338404e8a1434af0a6e65fc5d0a08";
-    hash = "sha256-3cz1VeDM0NHdYMiCDVnIq6Y/7rFSijhNrnxC36Yixxc=";
+    rev = "24d7eaa5d433bc2cbbba4f23552cd812506fefee";
+    hash = "sha256-BmBQSkLSq+BaxkzXEy3hlI3qNq2NCIoGKDKt7gyDz+s=";
   };
 
   nativeBuildInputs = [ makeWrapper ];
@@ -31,7 +32,18 @@ stdenvNoCC.mkDerivation {
     install -Dm755 dra-cla $out/bin/dra-cla
 
     wrapProgram $out/bin/dra-cla \
-      --prefix PATH : ${lib.makeBinPath [ gnugrep gnused curl mpv aria2 ffmpeg fzf openssl ]}
+      --prefix PATH : ${
+        lib.makeBinPath [
+          gnugrep
+          gnused
+          curl
+          mpv
+          aria2
+          ffmpeg
+          fzf
+          openssl
+        ]
+      }
 
     runHook postInstall
   '';
