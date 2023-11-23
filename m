From: "James Conroy-Finn" <git@invetica.co.uk>
To: nixpkgs@nixlore.dev
Subject: [PATCH 6/9] jet: Add version test
Date: Thu, 23 Nov 2023 19:11:27 +0000
Message-ID: <269479.patch.5006421b1505@nixpkgs.nixlore.dev>
In-Reply-To: <269479@nixpkgs.nixlore.dev>
References: <269479@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/269479/commits/5006421b150509be56f1973dea5b5bbbc438bd97
X-GitHub-Login: jcf
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/tools/jet/default.nix | 8 ++++++++
 1 file changed, 8 insertions(+)

diff --git a/pkgs/development/tools/jet/default.nix b/pkgs/development/tools/jet/default.nix
index 7fb232dc50b3..5bab7afd4a35 100644
--- a/pkgs/development/tools/jet/default.nix
+++ b/pkgs/development/tools/jet/default.nix
@@ -3,6 +3,8 @@
 , graalvmCEPackages
 , removeReferencesTo
 , fetchurl
+, testers
+, jet
 }:
 
 buildGraalvmNativeImage rec {
@@ -29,6 +31,12 @@ buildGraalvmNativeImage rec {
     remove-references-to -t ${graalvmDrv} $out/bin/${pname}
   '';
 
+  passthru.tests.version = testers.testVersion {
+    inherit version;
+    package = jet;
+    command = "jet --version";
+  };
+
   meta = with lib; {
     description = "CLI to transform between JSON, EDN, YAML and Transit, powered with a minimal query language";
     homepage = "https://github.com/borkdude/jet";
