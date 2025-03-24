From: "isabel" <isabel@isabelroses.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] gay: 1.2.9 -> 1.3.4
Date: Mon, 24 Mar 2025 12:08:58 +0000
Message-ID: <392697.patch.dd1e633fa96a@nixpkgs.nixlore.dev>
In-Reply-To: <392697@nixpkgs.nixlore.dev>
References: <392697@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/392697/commits/dd1e633fa96af120c23b12cc205d39007939ff9e
X-GitHub-Login: isabelroses
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/ga/gay/package.nix | 12 +++++++-----
 1 file changed, 7 insertions(+), 5 deletions(-)

diff --git a/pkgs/by-name/ga/gay/package.nix b/pkgs/by-name/ga/gay/package.nix
index 6afab31a77b8..b66c1067d1a2 100644
--- a/pkgs/by-name/ga/gay/package.nix
+++ b/pkgs/by-name/ga/gay/package.nix
@@ -1,18 +1,20 @@
 {
   lib,
-  python3,
+  python3Packages,
   fetchPypi,
 }:
-
-python3.pkgs.buildPythonApplication rec {
+python3Packages.buildPythonApplication rec {
   pname = "gay";
-  version = "1.2.9";
+  version = "1.3.4";
+  pyproject = true;
 
   src = fetchPypi {
     inherit pname version;
-    hash = "sha256-x+RVVgQvJwV5j7DLYS7AnXb4OMJ4v+l0awUuonQIgzY=";
+    hash = "sha256-pSxRrXnv4tfu7awVnOsQwC2ZOS4qsfCphFR/fpTNdPc=";
   };
 
+  build-system = [ python3Packages.setuptools ];
+
   meta = with lib; {
     homepage = "https://github.com/ms-jpq/gay";
     description = "Colour your text / terminal to be more gay";
