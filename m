From: "Atin Bainada" <atin4@proton.me>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] openboard: 1.7.1 -> 1.7.3
Date: Sun, 22 Dec 2024 21:04:51 +0000
Message-ID: <367458.patch.7fad8c800363@nixpkgs.nixlore.dev>
In-Reply-To: <367458@nixpkgs.nixlore.dev>
References: <367458@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/367458/commits/7fad8c800363dda8e0814f83ea90822b5dd2f23b
X-GitHub-Login: nixpkgs-ci
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

(cherry picked from commit d02e0f5e4b8cb30302126171d529430abaa3a6d9)
---
 .../graphics/openboard/default.nix            | 27 +++++--------------
 1 file changed, 7 insertions(+), 20 deletions(-)

diff --git a/pkgs/applications/graphics/openboard/default.nix b/pkgs/applications/graphics/openboard/default.nix
index f8ffdc12ec67..b07a13beb2b4 100644
--- a/pkgs/applications/graphics/openboard/default.nix
+++ b/pkgs/applications/graphics/openboard/default.nix
@@ -2,7 +2,6 @@
   stdenv,
   lib,
   fetchFromGitHub,
-  fetchpatch2,
   copyDesktopItems,
   makeDesktopItem,
   qmake,
@@ -56,31 +55,15 @@ let
 in
 stdenv.mkDerivation (finalAttrs: {
   pname = "openboard";
-  version = "1.7.1";
+  version = "1.7.3";
 
   src = fetchFromGitHub {
     owner = "OpenBoard-org";
     repo = "OpenBoard";
     rev = "v${finalAttrs.version}";
-    hash = "sha256-gXxxlAEuzMCvFu5oSQayNW191XAC/YKvldItYEFxvNM=";
+    hash = "sha256-Igp5WSVQ9FrzS2AhDDPwVBo76SaFw9xP6lqgW7S/KIE=";
   };
 
-  patches = [
-    # fix: Support FFmpeg 7.0
-    # https://github.com/OpenBoard-org/OpenBoard/pull/1017
-    (fetchpatch2 {
-      url = "https://github.com/OpenBoard-org/OpenBoard/commit/4f45b6c4016972cf5835f9188bda6197b1b4ed2f.patch?full_index=1";
-      hash = "sha256-MUJbHfOCMlRO4pg5scm+DrBsngZwB7UPuDJZss5x9Zs=";
-    })
-
-    # fix: Resolve FFmpeg 7.0 warnings
-    # https://github.com/OpenBoard-org/OpenBoard/pull/1017
-    (fetchpatch2 {
-      url = "https://github.com/OpenBoard-org/OpenBoard/commit/315bcac782e10cc6ceef1fc8b78fff40541ea38f.patch?full_index=1";
-      hash = "sha256-736eX+uXuZwHJxOXAgxs2/vjjD1JY9mMyj3rR45/7xk=";
-    })
-  ];
-
   postPatch = ''
     substituteInPlace OpenBoard.pro \
       --replace-fail '/usr/include/quazip5' '${lib.getDev quazip}/include/QuaZip-Qt5-${quazip.version}/quazip' \
@@ -167,8 +150,12 @@ stdenv.mkDerivation (finalAttrs: {
 
   meta = with lib; {
     description = "Interactive whiteboard application";
+    homepage = "https://openboard.ch/";
     license = licenses.gpl3Plus;
-    maintainers = with maintainers; [ fufexan ];
+    maintainers = with maintainers; [
+      atinba
+      fufexan
+    ];
     platforms = platforms.linux;
     mainProgram = "OpenBoard";
   };
