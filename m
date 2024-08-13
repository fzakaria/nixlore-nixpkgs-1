From: "Pavel Sobolev" <contact@paveloom.dev>
To: nixpkgs@nixlore.dev
Subject: [PATCH 4/5] picard: 2.12 -> 2.12.1
Date: Tue, 13 Aug 2024 18:03:42 +0000
Message-ID: <334446.patch.9925babdd35a@nixpkgs.nixlore.dev>
In-Reply-To: <334446@nixpkgs.nixlore.dev>
References: <334446@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/334446/commits/9925babdd35a54b5991c7d9de3799d60cbd224d5
X-GitHub-Login: paveloom
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/pi/picard/package.nix | 10 ++++------
 1 file changed, 4 insertions(+), 6 deletions(-)

diff --git a/pkgs/by-name/pi/picard/package.nix b/pkgs/by-name/pi/picard/package.nix
index 06f5e78968ff..14ae4fd88791 100644
--- a/pkgs/by-name/pi/picard/package.nix
+++ b/pkgs/by-name/pi/picard/package.nix
@@ -1,8 +1,6 @@
 {
   lib,
-  # Python 3.12 demonstrates a peculiar segmentation fault with pyqt5. Using
-  # pyqt6 with Python 3.12 should work, but this is not released yet.
-  python311Packages,
+  python3Packages,
   fetchFromGitHub,
 
   chromaprint,
@@ -14,20 +12,20 @@
 }:
 
 let
-  pythonPackages = python311Packages;
+  pythonPackages = python3Packages;
   pyqt5 = if enablePlayback then pythonPackages.pyqt5-multimedia else pythonPackages.pyqt5;
 in
 pythonPackages.buildPythonApplication rec {
   pname = "picard";
   # nix-update --commit picard --version-regex 'release-(.*)'
-  version = "2.12";
+  version = "2.12.1";
   pyproject = true;
 
   src = fetchFromGitHub {
     owner = "metabrainz";
     repo = "picard";
     rev = "refs/tags/release-${version}";
-    hash = "sha256-+++NDJzXw4tA5eQd24r+l3UK3YS8Jy1t9WNiEU9sH0Q=";
+    hash = "sha256-wKPE4lj3DIlY+X5A/MqhnwyrhPTXGjmUnLK1VWXUOas=";
   };
 
   build-system = [ pythonPackages.setuptools ];
