From: =?utf-8?q?Rolf_Schr=C3=B6der?= <rolf.schroeder@limbus-medtec.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/5] nextflow: add a passthru.tests.version
Date: Tue, 03 Sep 2024 07:46:22 +0000
Message-ID: <339197.patch.e7dac85a8173@nixpkgs.nixlore.dev>
In-Reply-To: <339197@nixpkgs.nixlore.dev>
References: <339197@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/339197/commits/e7dac85a8173ded92b679c21c43ee051d3eac028
X-GitHub-Login: rollf
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/interpreters/nextflow/default.nix | 8 ++++++++
 1 file changed, 8 insertions(+)

diff --git a/pkgs/development/interpreters/nextflow/default.nix b/pkgs/development/interpreters/nextflow/default.nix
index 187d1253e2c6..3b2a41919a06 100644
--- a/pkgs/development/interpreters/nextflow/default.nix
+++ b/pkgs/development/interpreters/nextflow/default.nix
@@ -11,6 +11,7 @@
   gawk,
   coreutils,
   bash,
+  testers,
 }:
 stdenv.mkDerivation (finalAttrs: {
   pname = "nextflow";
@@ -82,6 +83,13 @@ stdenv.mkDerivation (finalAttrs: {
       --set JAVA_HOME ${openjdk.home}
   '';
 
+  # versionCheckHook doesn't work as of 2024-09-23.
+  # See https://github.com/NixOS/nixpkgs/pull/339197#issuecomment-2363495060
+  passthru.tests.version = testers.testVersion {
+    package = finalAttrs.finalPackage;
+    command = "env HOME=$TMPDIR nextflow -version";
+  };
+
   meta = with lib; {
     description = "DSL for data-driven computational pipelines";
     longDescription = ''
