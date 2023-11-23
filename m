From: "James Conroy-Finn" <git@invetica.co.uk>
To: nixpkgs@nixlore.dev
Subject: [PATCH 7/9] zprint: Add version test
Date: Thu, 23 Nov 2023 19:11:28 +0000
Message-ID: <269479.patch.4bef5460b5c2@nixpkgs.nixlore.dev>
In-Reply-To: <269479@nixpkgs.nixlore.dev>
References: <269479@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/269479/commits/4bef5460b5c2a889b45deb9760900e4b0ae7ee05
X-GitHub-Login: jcf
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/tools/zprint/default.nix | 8 ++++++++
 1 file changed, 8 insertions(+)

diff --git a/pkgs/development/tools/zprint/default.nix b/pkgs/development/tools/zprint/default.nix
index c59c44d597d6..ac3ab104bb60 100644
--- a/pkgs/development/tools/zprint/default.nix
+++ b/pkgs/development/tools/zprint/default.nix
@@ -3,6 +3,8 @@
 , graalvmCEPackages
 , removeReferencesTo
 , fetchurl
+, testers
+, zprint
 }:
 
 buildGraalvmNativeImage rec {
@@ -31,6 +33,12 @@ buildGraalvmNativeImage rec {
     remove-references-to -t ${graalvmDrv} $out/bin/${pname}
   '';
 
+  passthru.tests.version = testers.testVersion {
+    inherit version;
+    package = zprint;
+    command = "zprint --version";
+  };
+
   meta = with lib; {
     description = "Clojure/EDN source code formatter and pretty printer";
     longDescription = ''
