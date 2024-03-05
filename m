From: "Xaver Himmelsbach" <xaver.himmelsbach@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/7] spotify-backup: modify default.nix according to packaging conventions
Date: Tue, 05 Mar 2024 00:47:07 +0000
Message-ID: <293368.patch.8b592063cadd@nixpkgs.nixlore.dev>
In-Reply-To: <293368@nixpkgs.nixlore.dev>
References: <293368@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/293368/commits/8b592063caddb46319d0f7eac575d79c683a3735
X-GitHub-Login: xaverhimmelsbach
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/tools/backup/spotify-backup/default.nix | 11 +++--------
 1 file changed, 3 insertions(+), 8 deletions(-)

diff --git a/pkgs/tools/backup/spotify-backup/default.nix b/pkgs/tools/backup/spotify-backup/default.nix
index 5fa94779dd6c..a4bab59e399d 100644
--- a/pkgs/tools/backup/spotify-backup/default.nix
+++ b/pkgs/tools/backup/spotify-backup/default.nix
@@ -5,7 +5,7 @@
 
 python3.pkgs.buildPythonPackage {
   pname = "spotify-backup";
-  version = "0.0.0-unstable-2023-02-24";
+  version = "0-unstable-2023-02-24";
 
   src = fetchFromGitHub {
     owner = "caseychu";
@@ -17,23 +17,18 @@ python3.pkgs.buildPythonPackage {
   preBuild = ''
     cat > setup.py << EOF
 from setuptools import setup
-
-setup(
-  scripts=[
-    'spotify-backup.py',
-  ],
-)
+setup(scripts=['spotify-backup.py'])
 EOF'';
 
   postInstall = ''
     mv -v $out/bin/spotify-backup.py $out/bin/spotify-backup
   '';
 
-  # meta.mainProgram = "spotify-backup";
   meta = with lib; {
     description = "A Python script that exports all of your Spotify playlists";
     homepage = "https://github.com/caseychu/spotify-backup";
     license = licenses.mit;
+    mainProgram = "spotify-backup";
   };
 }
 
