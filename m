From: "rein" <manavrj.07@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 08/17] Update default.nix
Date: Thu, 26 Dec 2024 17:08:33 +0000
Message-ID: <368381.patch.54323cae8df2@nixpkgs.nixlore.dev>
In-Reply-To: <368381@nixpkgs.nixlore.dev>
References: <368381@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/368381/commits/54323cae8df26085af4e483cb30e482c9ac4ce93
X-GitHub-Login: qxrein
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../python-modules/miniforge/default.nix      | 19 ++++++++++++++-----
 1 file changed, 14 insertions(+), 5 deletions(-)

diff --git a/pkgs/development/python-modules/miniforge/default.nix b/pkgs/development/python-modules/miniforge/default.nix
index 77076763641f..e4f5d883c430 100644
--- a/pkgs/development/python-modules/miniforge/default.nix
+++ b/pkgs/development/python-modules/miniforge/default.nix
@@ -1,4 +1,11 @@
-{ lib, buildPythonPackage, stdenv, fetchFromGitHub, python3, conda }:
+{
+  lib,
+  buildPythonPackage,
+  stdenv,
+  fetchFromGitHub,
+  python3,
+  conda,
+}:
 
 stdenv.mkDerivation rec {
   pname = "miniforge";
@@ -8,10 +15,13 @@ stdenv.mkDerivation rec {
     owner = "conda-forge";
     repo = "miniforge";
     rev = version;
-    hash = "sha256-Mtw0TI5LWv7aC2kCx7EStYXEUa9J3xTwUPpN/z9GvAQ="; 
+    hash = "sha256-Mtw0TI5LWv7aC2kCx7EStYXEUa9J3xTwUPpN/z9GvAQ=";
   };
 
-  buildInputs = [ python3 conda ];
+  buildInputs = [
+    python3
+    conda
+  ];
 
   installPhase = ''
     mkdir -p $out/bin
@@ -24,7 +34,6 @@ stdenv.mkDerivation rec {
     homepage = "https://github.com/conda-forge/miniforge";
     license = licenses.bsd3;
     platforms = platforms.unix;
-    maintainers = with maintainers;
-      [ qxrein ]; 
+    maintainers = with maintainers; [ qxrein ];
   };
 }
