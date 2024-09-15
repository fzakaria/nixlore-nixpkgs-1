From: "nicoo" <nicoo@mur.at>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] fetchRepoProject: support `hash` attribute
Date: Sun, 15 Sep 2024 10:11:42 +0000
Message-ID: <342031.patch.e98796f2a4da@nixpkgs.nixlore.dev>
In-Reply-To: <342031@nixpkgs.nixlore.dev>
References: <342031@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/342031/commits/e98796f2a4dacbe4439d77f92607843454945c0b
X-GitHub-Login: nicoonoclaste
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/build-support/fetchrepoproject/default.nix | 14 +++++++++++---
 1 file changed, 11 insertions(+), 3 deletions(-)

diff --git a/pkgs/build-support/fetchrepoproject/default.nix b/pkgs/build-support/fetchrepoproject/default.nix
index a5e79c8d4ef9..44d54a249926 100644
--- a/pkgs/build-support/fetchrepoproject/default.nix
+++ b/pkgs/build-support/fetchrepoproject/default.nix
@@ -1,6 +1,6 @@
 { lib, stdenvNoCC, gitRepo, cacert, copyPathsToStore }:
 
-{ name, manifest, rev ? "HEAD", sha256
+{ name, manifest, rev ? "HEAD", sha256 ? null, hash ? null
 # Optional parameters:
 , repoRepoURL ? "", repoRepoRev ? "", referenceDir ? "", manifestName ? ""
 , localManifests ? [], createMirror ? false, useArchive ? false
@@ -8,6 +8,7 @@
 
 assert repoRepoRev != "" -> repoRepoURL != "";
 assert createMirror -> !useArchive;
+assert lib.assertMsg ((sha256 != null) != (hash != null)) "exactly one of `sha256` or `hash` must be set";
 
 let
   inherit (lib)
@@ -34,14 +35,21 @@ let
 
   local_manifests = copyPathsToStore localManifests;
 
+  h = if hash != null then {
+    outputHash = hash;
+    outputHashAlgo = null;
+  } else {
+    outputHash = sha256;
+    outputHashAlgo = "sha256";
+  };
+
 in stdenvNoCC.mkDerivation {
   inherit name;
 
   inherit cacert manifest rev repoRepoURL repoRepoRev referenceDir; # TODO
 
-  outputHashAlgo = "sha256";
+  inherit (h) outputHash outputHashAlgo;
   outputHashMode = "recursive";
-  outputHash = sha256;
 
   preferLocalBuild = true;
   enableParallelBuilding = true;
