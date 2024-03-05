From: "Xaver Himmelsbach" <xaver.himmelsbach@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 5/7] spotify-backup: use simpler derivation
Date: Tue, 05 Mar 2024 00:47:09 +0000
Message-ID: <293368.patch.c20a64d16a1c@nixpkgs.nixlore.dev>
In-Reply-To: <293368@nixpkgs.nixlore.dev>
References: <293368@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/293368/commits/c20a64d16a1cb8f767c0cbdf1e496e96032f7625
X-GitHub-Login: xaverhimmelsbach
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/sp/spotify-backup/package.nix | 15 +++++++--------
 1 file changed, 7 insertions(+), 8 deletions(-)

diff --git a/pkgs/by-name/sp/spotify-backup/package.nix b/pkgs/by-name/sp/spotify-backup/package.nix
index a4bab59e399d..49bf8e66cfbe 100644
--- a/pkgs/by-name/sp/spotify-backup/package.nix
+++ b/pkgs/by-name/sp/spotify-backup/package.nix
@@ -1,9 +1,10 @@
 { lib
 , fetchFromGitHub
+, stdenv
 , python3
 }:
 
-python3.pkgs.buildPythonPackage {
+stdenv.mkDerivation {
   pname = "spotify-backup";
   version = "0-unstable-2023-02-24";
 
@@ -14,14 +15,12 @@ python3.pkgs.buildPythonPackage {
     hash = "sha256-+z9IWgtc71GPPLDqNU4PXFDyD5Dczp3Bbrwzy/DaIts=";
   };
 
-  preBuild = ''
-    cat > setup.py << EOF
-from setuptools import setup
-setup(scripts=['spotify-backup.py'])
-EOF'';
+  propagatedBuildInputs = [
+    python3
+  ];
 
-  postInstall = ''
-    mv -v $out/bin/spotify-backup.py $out/bin/spotify-backup
+  installPhase = ''
+    install -Dm755 spotify-backup.py $out/bin/spotify-backup
   '';
 
   meta = with lib; {
