From: "hauskens" <hauskens-git@disp.lease>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] twitch-dl: add ffmpeg to application path
Date: Sun, 29 Sep 2024 14:30:06 +0000
Message-ID: <345303.patch.776be097b370@nixpkgs.nixlore.dev>
In-Reply-To: <345303@nixpkgs.nixlore.dev>
References: <345303@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/345303/commits/776be097b370fa063f6a8c2657197abd3cfe9cbd
X-GitHub-Login: hauskens
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

- Added ffmpeg to PATH
- Added Hausken as maintainer
---
 pkgs/by-name/tw/twitch-dl/package.nix | 8 +++++++-
 1 file changed, 7 insertions(+), 1 deletion(-)

diff --git a/pkgs/by-name/tw/twitch-dl/package.nix b/pkgs/by-name/tw/twitch-dl/package.nix
index 4ae7a2e7b87a..18c446dcf498 100644
--- a/pkgs/by-name/tw/twitch-dl/package.nix
+++ b/pkgs/by-name/tw/twitch-dl/package.nix
@@ -3,6 +3,7 @@
 , python3Packages
 , installShellFiles
 , scdoc
+, ffmpeg
 }:
 
 python3Packages.buildPythonApplication rec {
@@ -28,6 +29,7 @@ python3Packages.buildPythonApplication rec {
     scdoc
   ];
 
+
   propagatedBuildInputs = with python3Packages; [
     click
     httpx
@@ -58,6 +60,10 @@ python3Packages.buildPythonApplication rec {
     "twitchdl.commands"
   ];
 
+  makeWrapperArgs = [
+    "--prefix" "PATH" ":" (lib.makeBinPath [ ffmpeg ])
+  ];
+
   postInstall = ''
     scdoc < twitch-dl.1.scd > twitch-dl.1
     installManPage twitch-dl.1
@@ -72,7 +78,7 @@ python3Packages.buildPythonApplication rec {
     homepage = "https://github.com/ihabunek/twitch-dl";
     changelog = "https://github.com/ihabunek/twitch-dl/blob/${src.rev}/CHANGELOG.md";
     license = licenses.gpl3Only;
-    maintainers = with maintainers; [ pbsds ];
+    maintainers = with maintainers; [ pbsds hausken ];
     mainProgram = "twitch-dl";
   };
 }
