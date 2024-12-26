From: "rein" <manavrj.07@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 11/17] Update default.nix
Date: Thu, 26 Dec 2024 17:08:36 +0000
Message-ID: <368381.patch.ba6c0e1e919b@nixpkgs.nixlore.dev>
In-Reply-To: <368381@nixpkgs.nixlore.dev>
References: <368381@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/368381/commits/ba6c0e1e919bf24f82d28849ff10e074b6bbf2c1
X-GitHub-Login: qxrein
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/miniforge/default.nix | 11 +++++------
 1 file changed, 5 insertions(+), 6 deletions(-)

diff --git a/pkgs/development/python-modules/miniforge/default.nix b/pkgs/development/python-modules/miniforge/default.nix
index 82141227edd2..e5fff41d22d0 100644
--- a/pkgs/development/python-modules/miniforge/default.nix
+++ b/pkgs/development/python-modules/miniforge/default.nix
@@ -1,6 +1,5 @@
 {
   lib,
-  buildPythonPackage,
   stdenv,
   fetchFromGitHub,
   python3,
@@ -25,15 +24,15 @@ stdenv.mkDerivation rec {
 
   installPhase = ''
     mkdir -p $out/bin
-    cp -r * $out/
-    ln -s $out/miniforge3/bin/conda $out/bin/miniforge-conda
+    cp -r Miniforge3/* $out/
+    ln -s ${conda}/bin/conda $out/bin/miniforge-conda
   '';
 
-  meta = {
+  meta = with lib; {
     description = "Conda-forge distribution with mamba";
     homepage = "https://github.com/conda-forge/miniforge";
-    license = with licenses; [ bsd3 ];
+    license = licenses.bsd3;
     platforms = platforms.unix;
-    maintainers = with maintainers; [ qxrein ];
+    maintainers = [ "qxrein" ];
   };
 }
