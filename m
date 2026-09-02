From: "Hythera" <87016780+Hythera@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/3] opsdroid: 0.30.0 -> 0.31.0
Date: Wed, 02 Sep 2026 18:52:05 +0000
Message-ID: <559242.patch.7761086f9632@nixpkgs.nixlore.dev>
In-Reply-To: <559242@nixpkgs.nixlore.dev>
References: <559242@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/559242/commits/7761086f9632a9d4f4b08d6f8541af429bb6569d
X-GitHub-Login: Hythera
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

changelog: https://github.com/opsdroid/opsdroid/releases/tag/v0.31.0

diff: https://github.com/opsdroid/opsdroid/compare/v0.30.0...v0.31.0
---
 pkgs/by-name/op/opsdroid/package.nix | 8 ++++----
 1 file changed, 4 insertions(+), 4 deletions(-)

diff --git a/pkgs/by-name/op/opsdroid/package.nix b/pkgs/by-name/op/opsdroid/package.nix
index 57bbfe9e8a8e..6be70b54901a 100644
--- a/pkgs/by-name/op/opsdroid/package.nix
+++ b/pkgs/by-name/op/opsdroid/package.nix
@@ -6,14 +6,14 @@
 
 python3Packages.buildPythonPackage rec {
   pname = "opsdroid";
-  version = "0.30.0";
+  version = "0.31.0";
   pyproject = true;
 
   src = fetchFromGitHub {
     owner = "opsdroid";
     repo = "opsdroid";
     tag = "v${version}";
-    hash = "sha256-7H44wdhJD4Z6OP1sUmSGlepuvx+LlwKLq7iR8cwqR24=";
+    hash = "sha256-47KTxq2V+2JhV8I9BgKp+S2sAmZsy+hddewjNeWGwiw=";
   };
 
   build-system = with python3Packages; [ setuptools ];
@@ -21,7 +21,6 @@ python3Packages.buildPythonPackage rec {
   dependencies = with python3Packages; [
     aiohttp
     aiohttp-middlewares
-    aioredis
     aiosqlite
     appdirs
     arrow
@@ -36,14 +35,15 @@ python3Packages.buildPythonPackage rec {
     emoji
     get-video-properties
     ibm-watson
+    imagesize
     (matrix-nio.override { withVodozemac = true; })
     mattermostdriver
     motor
     multidict
     nbconvert
     nbformat
-    opsdroid-get-image-size
     parse
+    pkg-resources-backport # for pkg_resources
     puremagic
     pycron
     python-olm
