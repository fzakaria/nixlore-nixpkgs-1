From: "Sergei Trofimovich" <slyich@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] endgame-singularity: 1.00 -> 1.00-unstable-2025-03-18
Date: Tue, 22 Apr 2025 23:44:18 +0000
Message-ID: <400962.patch.0171c125c046@nixpkgs.nixlore.dev>
In-Reply-To: <400962@nixpkgs.nixlore.dev>
References: <400962@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/400962/commits/0171c125c046ee75b05413a9dd2b679835e7df31
X-GitHub-Login: trofi
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Latest release crashes in the middle of the game when base setup is
attempted. THe upstream has the fix from last year at:
https://github.com/singularity/singularity/commit/57013b621d641ae9b0b2554918807a88b7727b87

But needs a few backports to make it apply. Let's track `master` instead.
---
 pkgs/by-name/en/endgame-singularity/package.nix | 15 ++++++++++++---
 1 file changed, 12 insertions(+), 3 deletions(-)

diff --git a/pkgs/by-name/en/endgame-singularity/package.nix b/pkgs/by-name/en/endgame-singularity/package.nix
index 38b8a4fcab45..6712437c60be 100644
--- a/pkgs/by-name/en/endgame-singularity/package.nix
+++ b/pkgs/by-name/en/endgame-singularity/package.nix
@@ -5,17 +5,18 @@
   unzip,
   python3,
   enableDefaultMusicPack ? true,
+  unstableGitUpdater,
 }:
 
 let
   pname = "endgame-singularity";
-  version = "1.00";
+  version = "1.00-unstable-2025-03-18";
 
   main_src = fetchFromGitHub {
     owner = "singularity";
     repo = "singularity";
-    rev = "v${version}";
-    sha256 = "0ndrnxwii8lag6vrjpwpf5n36hhv223bb46d431l9gsigbizv0hl";
+    rev = "8bbc2322ad1a0e83f78f5af731dfa97b6bd63f9c";
+    hash = "sha256-HiFE746JtGjZJbiKhB3ubfb376tJmz78jUfdu3/RQic=";
   };
 
   music_src = fetchurl {
@@ -44,6 +45,14 @@ python3.pkgs.buildPythonApplication {
           # ↑ we cannot glob on [...]/music, it doesn't exist yet
   '';
 
+  passthru = {
+    # for the updater
+    src = main_src;
+    updateScript = unstableGitUpdater {
+      tagPrefix = "v";
+    };
+  };
+
   meta = {
     homepage = "http://www.emhsoft.com/singularity/";
     description = "Simulation game about strong AI";
