From: "Wroclaw" <wroclaw223@outlook.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 24/33] pixel2svg: don't use python310Packages for dependencies
Date: Thu, 03 Apr 2025 15:25:08 +0000
Message-ID: <395785.patch.d34252171d61@nixpkgs.nixlore.dev>
In-Reply-To: <395785@nixpkgs.nixlore.dev>
References: <395785@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/395785/commits/d34252171d61ebab30d1dd0953b8b7bf6a891cdf
X-GitHub-Login: amozeo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/tools/graphics/pixel2svg/default.nix | 7 ++++---
 1 file changed, 4 insertions(+), 3 deletions(-)

diff --git a/pkgs/tools/graphics/pixel2svg/default.nix b/pkgs/tools/graphics/pixel2svg/default.nix
index 1135804cde70..006c47f87660 100644
--- a/pkgs/tools/graphics/pixel2svg/default.nix
+++ b/pkgs/tools/graphics/pixel2svg/default.nix
@@ -2,10 +2,11 @@
   lib,
   buildPythonPackage,
   fetchurl,
-  python310Packages,
+  pillow,
+  svgwrite,
 }:
 
-python310Packages.buildPythonPackage rec {
+buildPythonPackage rec {
   pname = "pixel2svg";
   version = "0.3.0";
 
@@ -14,7 +15,7 @@ python310Packages.buildPythonPackage rec {
     sha256 = "sha256-aqcTTmZKcdRdVd8GGz5cuaQ4gjPapVJNtiiZu22TZgQ=";
   };
 
-  propagatedBuildInputs = with python310Packages; [
+  propagatedBuildInputs = [
     pillow
     svgwrite
   ];
