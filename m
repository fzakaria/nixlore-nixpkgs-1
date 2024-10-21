From: "Tomo" <tomodachi94@protonmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] python3Packages.clickclick: update upstream location
Date: Mon, 21 Oct 2024 06:32:05 +0000
Message-ID: <350156.patch.727427cdf541@nixpkgs.nixlore.dev>
In-Reply-To: <350156@nixpkgs.nixlore.dev>
References: <350156@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/350156/commits/727427cdf541c16bda558cc9494104ca0995c47b
X-GitHub-Login: tomodachi94
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Upstream moved to https://codeberg.org/hjacobs/python-clickclick

Source:
https://github.com/hjacobs/python-clickclick/commit/ed14a63e007dab504607bc9e7aa5d09a780a82c4

Part of #346385
---
 pkgs/development/python-modules/clickclick/default.nix | 7 ++++---
 1 file changed, 4 insertions(+), 3 deletions(-)

diff --git a/pkgs/development/python-modules/clickclick/default.nix b/pkgs/development/python-modules/clickclick/default.nix
index 117e5c0c4196..f3352cd062c4 100644
--- a/pkgs/development/python-modules/clickclick/default.nix
+++ b/pkgs/development/python-modules/clickclick/default.nix
@@ -1,7 +1,7 @@
 {
   lib,
   buildPythonPackage,
-  fetchFromGitHub,
+  fetchFromGitea,
   flake8,
   click,
   pyyaml,
@@ -15,7 +15,8 @@ buildPythonPackage rec {
   version = "1.2.2";
   format = "setuptools";
 
-  src = fetchFromGitHub {
+  src = fetchFromGitea {
+    domain = "codeberg.org";
     owner = "hjacobs";
     repo = "python-clickclick";
     rev = version;
@@ -38,7 +39,7 @@ buildPythonPackage rec {
 
   meta = with lib; {
     description = "Click command line utilities";
-    homepage = "https://github.com/hjacobs/python-clickclick/";
+    homepage = "https://codeberg.org/hjacobs/python-clickclick/";
     license = licenses.asl20;
   };
 }
