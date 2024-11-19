From: "Tomodachi94" <tomodachi94@protonmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 5/6] mkgmap-splitter: migrate to ant setup hook
Date: Tue, 19 Nov 2024 05:55:31 +0000
Message-ID: <357162.patch.a043e4b6e8bc@nixpkgs.nixlore.dev>
In-Reply-To: <357162@nixpkgs.nixlore.dev>
References: <357162@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/357162/commits/a043e4b6e8bce0dbe199fbc4dba00adcc11cdd0e
X-GitHub-Login: tomodachi94
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../misc/mkgmap/splitter/default.nix            | 17 +++++------------
 1 file changed, 5 insertions(+), 12 deletions(-)

diff --git a/pkgs/applications/misc/mkgmap/splitter/default.nix b/pkgs/applications/misc/mkgmap/splitter/default.nix
index 7e3c40d7f9c6..5cd943af232e 100644
--- a/pkgs/applications/misc/mkgmap/splitter/default.nix
+++ b/pkgs/applications/misc/mkgmap/splitter/default.nix
@@ -62,24 +62,17 @@ stdenv.mkDerivation rec {
   nativeBuildInputs = [
     jdk
     ant
+    ant.hook
     makeWrapper
     stripJavaArchivesHook
   ];
 
-  buildPhase = ''
-    runHook preBuild
-    ant
-    runHook postBuild
-  '';
-
   inherit doCheck;
 
-  checkPhase = ''
-    runHook preCheck
-    ant run.tests
-    ant run.func-tests
-    runHook postCheck
-  '';
+  antCheckFlags = [
+    "run.tests"
+    "run.func-tests"
+  ];
 
   installPhase = ''
     runHook preInstall
