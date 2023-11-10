From: "James Baker" <j.baker@outlook.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] [plyfile] fix build
Date: Fri, 10 Nov 2023 16:18:48 +0000
Message-ID: <266695.patch.b731c385b04c@nixpkgs.nixlore.dev>
In-Reply-To: <266695@nixpkgs.nixlore.dev>
References: <266695@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/266695/commits/b731c385b04c4161d12747ad5c9c725f902ede3b
X-GitHub-Login: j-baker
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

the release being used can only be built as a pyproject, using pdm-pep517.
---
 pkgs/development/python-modules/plyfile/default.nix | 4 +++-
 1 file changed, 3 insertions(+), 1 deletion(-)

diff --git a/pkgs/development/python-modules/plyfile/default.nix b/pkgs/development/python-modules/plyfile/default.nix
index 20495ba0dd01..a4b9ae7dcc79 100644
--- a/pkgs/development/python-modules/plyfile/default.nix
+++ b/pkgs/development/python-modules/plyfile/default.nix
@@ -1,4 +1,4 @@
-{ lib, fetchPypi, buildPythonPackage, numpy
+{ lib, fetchPypi, buildPythonPackage, numpy, pdm-pep517
 }:
 
 buildPythonPackage rec {
@@ -11,6 +11,8 @@ buildPythonPackage rec {
   };
 
   propagatedBuildInputs = [ numpy ];
+  buildInputs = [ pdm-pep517 ];
+  pyproject = true;
 
   meta = with lib; {
     description = "NumPy-based text/binary PLY file reader/writer for Python";
