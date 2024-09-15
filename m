From: "Joshua Trees" <me@jtrees.io>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] peertube-viewer: clean up package a bit
Date: Sun, 15 Sep 2024 21:14:05 +0000
Message-ID: <342146.patch.602a8585576f@nixpkgs.nixlore.dev>
In-Reply-To: <342146@nixpkgs.nixlore.dev>
References: <342146@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/342146/commits/602a8585576f1506790d28b9e6466b4032739f5f
X-GitHub-Login: jtrees
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

- remove unnecessary youtube-dl arg
- remove unnecessary rec keyword
- add meta.mainProgram to make "nix run" work
---
 pkgs/by-name/pe/peertube-viewer/package.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/pe/peertube-viewer/package.nix b/pkgs/by-name/pe/peertube-viewer/package.nix
index 5d3583c2f73c..749948f2ccf2 100644
--- a/pkgs/by-name/pe/peertube-viewer/package.nix
+++ b/pkgs/by-name/pe/peertube-viewer/package.nix
@@ -2,10 +2,9 @@
   lib,
   fetchFromGitLab,
   rustPlatform,
-  youtube-dl,
 }:
 
-rustPlatform.buildRustPackage rec {
+rustPlatform.buildRustPackage {
   pname = "peertube-viewer";
   version = "1.8.6";
 
@@ -23,5 +22,6 @@ rustPlatform.buildRustPackage rec {
     homepage = "https://gitlab.com/peertube-viewer/peertube-viewer-rs";
     license = licenses.agpl3Only;
     maintainers = with maintainers; [ haruki7049 ];
+    mainProgram = "peertube-viewer-rs";
   };
 }
