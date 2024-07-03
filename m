From: "seth" <getchoo@tuta.io>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/5] mopidy-spotify: modernize
Date: Wed, 03 Jul 2024 20:58:20 +0000
Message-ID: <324411.patch.67db17ed9080@nixpkgs.nixlore.dev>
In-Reply-To: <324411@nixpkgs.nixlore.dev>
References: <324411@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/324411/commits/67db17ed9080f14d3825f69a33351743706d748e
X-GitHub-Login: getchoo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

- set `pyproject` explicitly
- set `build-system` explicitly
- propagatedBuildInputs -> dependencies
- https://github.com/NixOS/nixpkgs/issues/208242
---
 pkgs/applications/audio/mopidy/spotify.nix | 17 ++++++++++-------
 1 file changed, 10 insertions(+), 7 deletions(-)

diff --git a/pkgs/applications/audio/mopidy/spotify.nix b/pkgs/applications/audio/mopidy/spotify.nix
index c47c4f207e5d..b316753c108a 100644
--- a/pkgs/applications/audio/mopidy/spotify.nix
+++ b/pkgs/applications/audio/mopidy/spotify.nix
@@ -6,9 +6,10 @@
   unstableGitUpdater,
 }:
 
-pythonPackages.buildPythonApplication rec {
+pythonPackages.buildPythonApplication {
   pname = "mopidy-spotify";
   version = "4.1.1-unstable-2024-02-27";
+  pyproject = true;
 
   src = fetchFromGitHub {
     owner = "mopidy";
@@ -17,21 +18,23 @@ pythonPackages.buildPythonApplication rec {
     hash = "sha256-RkXDzAbOOll3uCNZ2mFRnjqMkT/NkXOGjywLRTC9i60=";
   };
 
-  propagatedBuildInputs = [
+  build-system = [ pythonPackages.setuptools ];
+
+  dependencies = [
     mopidy
     pythonPackages.responses
   ];
 
-  nativeBuildInputs = [ pythonPackages.pytestCheckHook ];
+  nativeCheckInputs = [ pythonPackages.pytestCheckHook ];
 
   pythonImportsCheck = [ "mopidy_spotify" ];
 
   passthru.updateScript = unstableGitUpdater { tagPrefix = "v"; };
 
-  meta = with lib; {
-    homepage = "https://github.com/mopidy/mopidy-spotify";
+  meta = {
     description = "Mopidy extension for playing music from Spotify";
-    license = licenses.asl20;
-    maintainers = with maintainers; [ getchoo ];
+    homepage = "https://github.com/mopidy/mopidy-spotify";
+    license = lib.licenses.asl20;
+    maintainers = with lib.maintainers; [ getchoo ];
   };
 }
