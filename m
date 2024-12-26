From: "rein" <manavrj.07@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 03/17] Update default.nix
Date: Thu, 26 Dec 2024 17:08:28 +0000
Message-ID: <368381.patch.b0a11f62c111@nixpkgs.nixlore.dev>
In-Reply-To: <368381@nixpkgs.nixlore.dev>
References: <368381@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/368381/commits/b0a11f62c1112ba2586533a7e35aeba063f0dae8
X-GitHub-Login: qxrein
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../python-modules/miniforge/default.nix       | 18 ++++++------------
 1 file changed, 6 insertions(+), 12 deletions(-)

diff --git a/pkgs/development/python-modules/miniforge/default.nix b/pkgs/development/python-modules/miniforge/default.nix
index 448028375bc7..ce2f6fb777c6 100644
--- a/pkgs/development/python-modules/miniforge/default.nix
+++ b/pkgs/development/python-modules/miniforge/default.nix
@@ -1,9 +1,4 @@
-{ lib
-, stdenv
-, fetchFromGitHub
-, python3
-, conda
-}:
+{ lib, stdenv, fetchFromGitHub, python3, conda }:
 
 stdenv.mkDerivation rec {
   pname = "miniforge";
@@ -13,13 +8,11 @@ stdenv.mkDerivation rec {
     owner = "conda-forge";
     repo = "miniforge";
     rev = version;
-    sha256 = "sha256-Mtw0TI5LWv7aC2kCx7EStYXEUa9J3xTwUPpN/z9GvAQ=";  # Will be provided by nix-build error
+    sha256 =
+      "sha256-Mtw0TI5LWv7aC2kCx7EStYXEUa9J3xTwUPpN/z9GvAQ="; 
   };
 
-  buildInputs = [
-    python3
-    conda
-  ];
+  buildInputs = [ python3 conda ];
 
   installPhase = ''
     mkdir -p $out/bin
@@ -32,6 +25,7 @@ stdenv.mkDerivation rec {
     homepage = "https://github.com/conda-forge/miniforge";
     license = licenses.bsd3;
     platforms = platforms.unix;
-    maintainers = with maintainers; [ ];  # Add your maintainer handle after PR to nixpkgs-maintainers
+    maintainers = with maintainers;
+      [ ]; 
   };
 }
