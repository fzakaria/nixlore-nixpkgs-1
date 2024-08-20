From: "Emily" <vcs@emily.moe>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/5] orca-slicer: unpin OpenCV 2
Date: Tue, 20 Aug 2024 19:22:23 +0000
Message-ID: <336141.patch.54f844da50e5@nixpkgs.nixlore.dev>
In-Reply-To: <336141@nixpkgs.nixlore.dev>
References: <336141@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/336141/commits/54f844da50e5259760ad91e8e9c2b274197659ed
X-GitHub-Login: emilazy
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This builds fine with OpenCV 4.
---
 pkgs/applications/misc/bambu-studio/orca-slicer.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/applications/misc/bambu-studio/orca-slicer.nix b/pkgs/applications/misc/bambu-studio/orca-slicer.nix
index 7428453a20cc..353252dfea17 100644
--- a/pkgs/applications/misc/bambu-studio/orca-slicer.nix
+++ b/pkgs/applications/misc/bambu-studio/orca-slicer.nix
@@ -2,7 +2,7 @@
   lib,
   fetchFromGitHub,
   bambu-studio,
-  opencv2,
+  opencv,
 }:
 bambu-studio.overrideAttrs (
   finalAttrs: previousAttrs: {
@@ -28,7 +28,7 @@ bambu-studio.overrideAttrs (
     buildInputs =
       previousAttrs.buildInputs
       ++ [
-        opencv2
+        opencv
       ];
 
     preFixup = ''
