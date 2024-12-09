From: "Gaetan Lepage" <gaetan@glepage.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python312Packages.minari: 0.5.1 -> 0.5.2
Date: Mon, 09 Dec 2024 16:06:44 +0000
Message-ID: <363623.patch.c152995942ff@nixpkgs.nixlore.dev>
In-Reply-To: <363623@nixpkgs.nixlore.dev>
References: <363623@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/363623/commits/c152995942ff5ad97f0991b5b076069e120d070a
X-GitHub-Login: GaetanLepage
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Diff: https://github.com/Farama-Foundation/Minari/compare/refs/tags/v0.5.1...v0.5.2

Changelog: https://github.com/Farama-Foundation/Minari/releases/tag/v0.5.2
---
 pkgs/development/python-modules/minari/default.nix | 12 +++++++++---
 1 file changed, 9 insertions(+), 3 deletions(-)

diff --git a/pkgs/development/python-modules/minari/default.nix b/pkgs/development/python-modules/minari/default.nix
index 7d8cee4b8ea6..ff929ad47ded 100644
--- a/pkgs/development/python-modules/minari/default.nix
+++ b/pkgs/development/python-modules/minari/default.nix
@@ -19,6 +19,7 @@
   google-cloud-storage,
   tqdm,
   h5py,
+  huggingface-hub,
   mktestdocs,
   pytest,
 
@@ -29,14 +30,14 @@
 
 buildPythonPackage rec {
   pname = "minari";
-  version = "0.5.1";
+  version = "0.5.2";
   pyproject = true;
 
   src = fetchFromGitHub {
     owner = "Farama-Foundation";
     repo = "Minari";
-    rev = "refs/tags/v${version}";
-    hash = "sha256-LriUPl9lrIDz5tzZIOxhj8C2q0LZr6AgJGRw/cWp4Fs=";
+    tag = "v${version}";
+    hash = "sha256-7iIM1WGQRmhUh8idP/vtLnAbBncK6ezMyTvSAKW/9FE=";
   };
 
   build-system = [
@@ -59,6 +60,11 @@ buildPythonPackage rec {
       tqdm
     ];
     hdf5 = [ h5py ];
+    hf = [ huggingface-hub ];
+    integrations = [
+      # agilerl
+      # d3rlpy
+    ];
     testing = [
       # gymnasium-robotics
       mktestdocs
