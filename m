From: "Luiz Carvalho" <luizcmpc@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] Update default.nix
Date: Tue, 29 Oct 2024 22:49:01 +0000
Message-ID: <352221.patch.4668654ebd4c@nixpkgs.nixlore.dev>
In-Reply-To: <352221@nixpkgs.nixlore.dev>
References: <352221@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/352221/commits/4668654ebd4c0499971dc14eb138d661c0a76a64
X-GitHub-Login: saiintbrisson
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/tools/admin/pulumi/default.nix | 3 ++-
 1 file changed, 2 insertions(+), 1 deletion(-)

diff --git a/pkgs/tools/admin/pulumi/default.nix b/pkgs/tools/admin/pulumi/default.nix
index 956886468999..4c57f7d7001b 100644
--- a/pkgs/tools/admin/pulumi/default.nix
+++ b/pkgs/tools/admin/pulumi/default.nix
@@ -67,6 +67,7 @@ buildGoModule rec {
     rm -R codegen/{dotnet,go,nodejs,python}/gen_program_test
 
     unset PULUMI_ACCESS_TOKEN
+    export PULUMI_DISABLE_AUTOMATIC_PLUGIN_ACQUISITION=true
   '' + lib.optionalString stdenv.hostPlatform.isDarwin ''
     export PULUMI_HOME=$(mktemp -d)
   '';
@@ -99,7 +100,7 @@ buildGoModule rec {
         "TestProgressEvents"
         # This test depends on having a PULUMI_ACCESS_TOKEN but is not skipped when one is not provided.
         # Other tests are skipped when the env var is missing. I guess they forgot about this one.
-        "TestPulumiNewSetsTemplateTag/python"
+        "TestPulumiNewSetsTemplateTag"
         # Both tests require having a "pulumi-language-yaml" plugin installed since pulumi/pulumi#17285,
         # which I'm not sure how to add.
         "TestProjectNameDefaults"
