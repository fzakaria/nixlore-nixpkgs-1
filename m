From: "Gabor Pihaj" <gabor.pihaj@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] Update scalafix from v0.10.0 to v0.11.1
Date: Thu, 21 Dec 2023 12:45:10 +0000
Message-ID: <275815.patch.2e1a1a32c4dd@nixpkgs.nixlore.dev>
In-Reply-To: <275815@nixpkgs.nixlore.dev>
References: <275815@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/275815/commits/2e1a1a32c4ddebd193bb6658f06689d1011b6775
X-GitHub-Login: voidcontext
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/tools/scalafix/default.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/development/tools/scalafix/default.nix b/pkgs/development/tools/scalafix/default.nix
index 3d57bdbd92c5..4d4f533d1d34 100644
--- a/pkgs/development/tools/scalafix/default.nix
+++ b/pkgs/development/tools/scalafix/default.nix
@@ -2,17 +2,17 @@
 
 let
   baseName = "scalafix";
-  version = "0.10.0";
+  version = "0.11.1";
   deps = stdenv.mkDerivation {
     name = "${baseName}-deps-${version}";
     buildCommand = ''
       export COURSIER_CACHE=$(pwd)
-      ${coursier}/bin/cs fetch ch.epfl.scala:scalafix-cli_2.13.8:${version} > deps
+      ${coursier}/bin/cs fetch ch.epfl.scala:scalafix-cli_2.13.12:${version} > deps
       mkdir -p $out/share/java
       cp $(< deps) $out/share/java/
     '';
     outputHashMode = "recursive";
-    outputHash     = "sha256-lDeg90L484MggtQ2a9OyHv4UcfLPjzG3OJZCaWW2AC8=";
+    outputHash     = "sha256-8W0hmQlGhYvaqtYPvpXmWiw1/7yLeYlEpG8wJFov2Jc=";
   };
 in
 stdenv.mkDerivation {
