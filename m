From: "seth" <getchoo@tuta.io>
To: nixpkgs@nixlore.dev
Subject: [PATCH 4/5] mopidy-spotify: use nix-update-script for updateScript
Date: Wed, 03 Jul 2024 20:58:21 +0000
Message-ID: <324411.patch.beac2a59f95b@nixpkgs.nixlore.dev>
In-Reply-To: <324411@nixpkgs.nixlore.dev>
References: <324411@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/324411/commits/beac2a59f95b623a3d4f6b589943ab0483500dfc
X-GitHub-Login: getchoo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/applications/audio/mopidy/spotify.nix | 6 ++++--
 1 file changed, 4 insertions(+), 2 deletions(-)

diff --git a/pkgs/applications/audio/mopidy/spotify.nix b/pkgs/applications/audio/mopidy/spotify.nix
index b316753c108a..956e2790a516 100644
--- a/pkgs/applications/audio/mopidy/spotify.nix
+++ b/pkgs/applications/audio/mopidy/spotify.nix
@@ -3,7 +3,7 @@
   fetchFromGitHub,
   pythonPackages,
   mopidy,
-  unstableGitUpdater,
+  nix-update-script,
 }:
 
 pythonPackages.buildPythonApplication {
@@ -29,7 +29,9 @@ pythonPackages.buildPythonApplication {
 
   pythonImportsCheck = [ "mopidy_spotify" ];
 
-  passthru.updateScript = unstableGitUpdater { tagPrefix = "v"; };
+  passthru = {
+    updateScript = nix-update-script { };
+  };
 
   meta = {
     description = "Mopidy extension for playing music from Spotify";
