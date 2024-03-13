From: "OPNA2608" <opna2608@protonmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/3] corrscope: Switch to regular ffmpeg
Date: Wed, 13 Mar 2024 13:04:28 +0000
Message-ID: <295607.patch.5475817996d3@nixpkgs.nixlore.dev>
In-Reply-To: <295607@nixpkgs.nixlore.dev>
References: <295607@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/295607/commits/5475817996d3d3487557284d76ca719db54d1a72
X-GitHub-Login: OPNA2608
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

ffplay is now enabled in the regular one. If a full ffmpeg is desired, then it can just be overridden.
---
 pkgs/by-name/co/corrscope/package.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/by-name/co/corrscope/package.nix b/pkgs/by-name/co/corrscope/package.nix
index fbf46fc4aae8..a9d83f1a2224 100644
--- a/pkgs/by-name/co/corrscope/package.nix
+++ b/pkgs/by-name/co/corrscope/package.nix
@@ -2,7 +2,7 @@
 , lib
 , python3Packages
 , fetchFromGitHub
-, ffmpeg-full
+, ffmpeg
 , libsForQt5
 , testers
 , corrscope
@@ -30,7 +30,7 @@ python3Packages.buildPythonApplication rec {
   ]);
 
   buildInputs = [
-    ffmpeg-full
+    ffmpeg
   ] ++ (with libsForQt5; [
     qtbase
   ] ++ lib.optionals stdenv.hostPlatform.isLinux [
@@ -56,7 +56,7 @@ python3Packages.buildPythonApplication rec {
 
   preFixup = ''
     makeWrapperArgs+=(
-      --prefix PATH : ${lib.makeBinPath [ ffmpeg-full ]}
+      --prefix PATH : ${lib.makeBinPath [ ffmpeg ]}
       "''${qtWrapperArgs[@]}"
     )
   '';
