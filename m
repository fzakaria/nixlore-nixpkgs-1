From: "Ivan Trubach" <mr.trubach@icloud.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 08/11] pulumiPackages.pulumi-language-nodejs: clean up
Date: Sun, 16 Feb 2025 15:44:19 +0000
Message-ID: <382594.patch.feaffd719946@nixpkgs.nixlore.dev>
In-Reply-To: <382594@nixpkgs.nixlore.dev>
References: <382594@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/382594/commits/feaffd719946277aef433293b762e3bbec915213
X-GitHub-Login: tie
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../pulumi-language-nodejs.nix                | 32 +++++++++++++------
 1 file changed, 22 insertions(+), 10 deletions(-)

diff --git a/pkgs/tools/admin/pulumi-packages/pulumi-language-nodejs.nix b/pkgs/tools/admin/pulumi-packages/pulumi-language-nodejs.nix
index 5e7d27beab78..3a4c129c13a1 100644
--- a/pkgs/tools/admin/pulumi-packages/pulumi-language-nodejs.nix
+++ b/pkgs/tools/admin/pulumi-packages/pulumi-language-nodejs.nix
@@ -2,34 +2,46 @@
   lib,
   buildGoModule,
   pulumi,
+  bash,
   nodejs,
 }:
 buildGoModule rec {
-  inherit (pulumi) version src;
-
   pname = "pulumi-language-nodejs";
+  inherit (pulumi) version src;
 
   sourceRoot = "${src.name}/sdk/nodejs/cmd/pulumi-language-nodejs";
 
   vendorHash = "sha256-L91qIud8dWx7dWWEcknKUSTJe+f4OBL8wBg6dKUWgkQ=";
 
-  postPatch = ''
-    # Gives github.com/pulumi/pulumi/pkg/v3: is replaced in go.mod, but not marked as replaced in vendor/modules.txt etc
-    substituteInPlace language_test.go \
-      --replace "TestLanguage" \
-                "SkipTestLanguage"
-  '';
-
   ldflags = [
     "-s"
     "-w"
-    "-X github.com/pulumi/pulumi/sdk/v3/go/common/version.Version=${version}"
+    "-X=github.com/pulumi/pulumi/sdk/v3/go/common/version.Version=${version}"
+  ];
+
+  checkFlags = [
+    "-skip=^${
+      lib.concatStringsSep "$|^" [
+        "TestLanguage"
+      ]
+    }$"
   ];
 
   nativeCheckInputs = [
     nodejs
   ];
 
+  # For patchShebangsAuto (see scripts copied in postInstall).
+  buildInputs = [
+    bash
+  ];
+
+  postInstall = ''
+    cp -t "$out/bin" \
+      ../../dist/pulumi-resource-pulumi-nodejs \
+      ../../dist/pulumi-analyzer-policy
+  '';
+
   meta = {
     homepage = "https://www.pulumi.com/docs/iac/languages-sdks/javascript/";
     description = "Language host for Pulumi programs written in TypeScript & JavaScript (Node.js)";
