From: "zowoq" <59103226+zowoq@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python3Packages.mkdocs-redirects: switch to pyproject, hatchling
Date: Sat, 08 Feb 2025 01:26:51 +0000
Message-ID: <380257.patch.c1193da08af5@nixpkgs.nixlore.dev>
In-Reply-To: <380257@nixpkgs.nixlore.dev>
References: <380257@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/380257/commits/c1193da08af5e4638d948f2215b8c5e2c735649b
X-GitHub-Login: zowoq
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

was done upstream in https://github.com/mkdocs/mkdocs-redirects/commit/f3d0e12c982f3b25b4b7d128eba1704b8a60ff17 which was included in the 1.2.2 release
---
 pkgs/development/python-modules/mkdocs-redirects/default.nix | 5 ++++-
 1 file changed, 4 insertions(+), 1 deletion(-)

diff --git a/pkgs/development/python-modules/mkdocs-redirects/default.nix b/pkgs/development/python-modules/mkdocs-redirects/default.nix
index 6ffc9d975689..6a2d973b1af6 100644
--- a/pkgs/development/python-modules/mkdocs-redirects/default.nix
+++ b/pkgs/development/python-modules/mkdocs-redirects/default.nix
@@ -2,6 +2,7 @@
   lib,
   buildPythonPackage,
   fetchFromGitHub,
+  hatchling,
   mkdocs,
   pytestCheckHook,
 }:
@@ -9,7 +10,7 @@
 buildPythonPackage rec {
   pname = "mkdocs-redirects";
   version = "1.2.2";
-  format = "setuptools";
+  pyproject = true;
 
   src = fetchFromGitHub {
     owner = "mkdocs";
@@ -18,6 +19,8 @@ buildPythonPackage rec {
     hash = "sha256-YsMA00yajeGSqSB6CdKxGqyClC9Cgc3ImRBTucHEHhs=";
   };
 
+  build-system = [ hatchling ];
+
   propagatedBuildInputs = [ mkdocs ];
 
   nativeCheckInputs = [ pytestCheckHook ];
