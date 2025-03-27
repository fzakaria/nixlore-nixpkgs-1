From: "Thomas Watson" <twatson52@icloud.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] mission-planner: reduce closure size
Date: Thu, 27 Mar 2025 18:52:12 +0000
Message-ID: <393798.patch.438d311460eb@nixpkgs.nixlore.dev>
In-Reply-To: <393798@nixpkgs.nixlore.dev>
References: <393798@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/393798/commits/438d311460ebcb961d80d24821690b40410eb8a4
X-GitHub-Login: tpwrules
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The release zip file doesn't contain a top level directory. The previous
solution of `sourceRoot = "."` followed by an `installPhase` of `mv *
$out/...` does install correctly. However, this grabs detritus from the
Nix build sandbox root, in particular `env-vars`, resulting in an
accidental run-time dependency on many build-time inputs.

Fix by instead using a custom `unpackPhase` to change into an empty
directory, then extracting the release and proceeding with the
installation from there, so that only files from the release are
installed. This reduces closure size by ~425M.

Tested that Mission Planner opens and connects to a drone.
---
 pkgs/by-name/mi/mission-planner/package.nix | 12 +++++++++++-
 1 file changed, 11 insertions(+), 1 deletion(-)

diff --git a/pkgs/by-name/mi/mission-planner/package.nix b/pkgs/by-name/mi/mission-planner/package.nix
index 626f499f9e15..ccf1af203c1a 100644
--- a/pkgs/by-name/mi/mission-planner/package.nix
+++ b/pkgs/by-name/mi/mission-planner/package.nix
@@ -34,7 +34,17 @@ stdenv.mkDerivation rec {
     mono
     unzip
   ];
-  sourceRoot = ".";
+
+  # zip has no outer directory, so make one and unpack there
+  unpackPhase = ''
+    runHook preUnpack
+
+    mkdir -p source
+    cd source
+    unzip -q $src
+
+    runHook postUnpack
+  '';
 
   AOT_FILES = [
     "MissionPlanner.exe"
