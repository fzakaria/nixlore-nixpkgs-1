From: =?utf-8?q?Christian_K=C3=B6gler?= <ck3d@gmx.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] local-ai: 2.21.1 -> 2.22.1
Date: Fri, 01 Nov 2024 22:00:44 +0000
Message-ID: <352999.patch.2223d54d907d@nixpkgs.nixlore.dev>
In-Reply-To: <352999@nixpkgs.nixlore.dev>
References: <352999@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/352999/commits/2223d54d907d5fd4175d4a6fdf884b2e260f440e
X-GitHub-Login: ck3d
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/lo/local-ai/package.nix | 12 ++++++------
 pkgs/by-name/lo/local-ai/tests.nix   |  9 +++++++--
 2 files changed, 13 insertions(+), 8 deletions(-)

diff --git a/pkgs/by-name/lo/local-ai/package.nix b/pkgs/by-name/lo/local-ai/package.nix
index 766720dfd65b..ee73e0381de0 100644
--- a/pkgs/by-name/lo/local-ai/package.nix
+++ b/pkgs/by-name/lo/local-ai/package.nix
@@ -147,8 +147,8 @@ let
         src = fetchFromGitHub {
           owner = "ggerganov";
           repo = "llama.cpp";
-          rev = "96776405a17034dcfd53d3ddf5d142d34bdbb657";
-          hash = "sha256-V5Z+8cpllhDR0s4InoXyEU59a/qo2b5Xj8oeZd0rtGk=";
+          rev = "45f097645efb11b6d09a5b4adbbfd7c312ac0126";
+          hash = "sha256-kZlH+Xpt38Ymc9TW7qRVyN7ISwed4ycA0M0808+UcXM=";
           fetchSubmodules = true;
         };
         postPatch =
@@ -299,8 +299,8 @@ let
     src = fetchFromGitHub {
       owner = "ggerganov";
       repo = "whisper.cpp";
-      rev = "fdbfb460ed546452a5d53611bba66d10d842e719";
-      hash = "sha256-ZLSVPQUw1sp7sETk2w38qKq8ut7XNGuof2TUvFzjdPk=";
+      rev = "a5abfe6a90495f7bf19fe70d016ecc255e97359c";
+      hash = "sha256-XSPO1Wtqlq1krwAH98jMIGWa1Npmnjd5oCJ0lc3D3H4=";
     };
 
     nativeBuildInputs = [
@@ -431,12 +431,12 @@ let
       stdenv;
 
   pname = "local-ai";
-  version = "2.22.0";
+  version = "2.22.1";
   src = fetchFromGitHub {
     owner = "go-skynet";
     repo = "LocalAI";
     rev = "v${version}";
-    hash = "sha256-EwBgw0WXnK3E3ZyA1+Xk/o7Te7OCJWi7njefA4PDUJ0=";
+    hash = "sha256-vIjjGs3IIxnWlLsybQNWJHbWNnoInVh+otJ7vNODcik=";
   };
 
   prepare-sources =
diff --git a/pkgs/by-name/lo/local-ai/tests.nix b/pkgs/by-name/lo/local-ai/tests.nix
index eebc357489c7..06639536ff75 100644
--- a/pkgs/by-name/lo/local-ai/tests.nix
+++ b/pkgs/by-name/lo/local-ai/tests.nix
@@ -33,7 +33,10 @@ in
 
   health = testers.runNixOSTest {
     name = self.name + "-health";
-    nodes.machine = common-config;
+    nodes.machine = {
+      imports = [ common-config ];
+      virtualisation.memorySize = 2048;
+    };
     testScript =
       let
         port = "8080";
@@ -47,6 +50,8 @@ in
       '';
   };
 
+}
+// lib.optionalAttrs (!self.features.with_cublas) {
   # https://localai.io/features/embeddings/#bert-embeddings
   bert =
     let
@@ -73,7 +78,7 @@ in
       nodes.machine = {
         imports = [ common-config ];
         virtualisation.cores = 2;
-        virtualisation.memorySize = 2048;
+        virtualisation.memorySize = 4096;
         services.local-ai.models = models;
       };
       passthru = {
