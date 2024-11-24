From: "Sergei Volkov" <sergei.volkov@zalando.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] databricks-cli: 0.229.0 -> 0.234.0
Date: Sun, 24 Nov 2024 03:43:55 +0000
Message-ID: <358614.patch.54a53b9c4a1a@nixpkgs.nixlore.dev>
In-Reply-To: <358614@nixpkgs.nixlore.dev>
References: <358614@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/358614/commits/54a53b9c4a1a85eeec1e124865ef5e9b0df9bf59
X-GitHub-Login: github-actions
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

upstream update https://github.com/databricks/cli/releases/tag/v0.234.0

Test `TestConsistentDatabricksSdkVersion` was added to ignored as it
relies on internal subpackage which building is also skipped

(cherry picked from commit 1c8cc3b4881090552e93d756d892d1529687b32c)
---
 pkgs/by-name/da/databricks-cli/package.nix | 7 ++++---
 1 file changed, 4 insertions(+), 3 deletions(-)

diff --git a/pkgs/by-name/da/databricks-cli/package.nix b/pkgs/by-name/da/databricks-cli/package.nix
index 618a9940d6ec..b96716525b70 100644
--- a/pkgs/by-name/da/databricks-cli/package.nix
+++ b/pkgs/by-name/da/databricks-cli/package.nix
@@ -8,16 +8,16 @@
 
 buildGoModule rec {
   pname = "databricks-cli";
-  version = "0.229.0";
+  version = "0.234.0";
 
   src = fetchFromGitHub {
     owner = "databricks";
     repo = "cli";
     rev = "v${version}";
-    hash = "sha256-ap2IypBPFV4yJVXRS8zSXC0kW/QKpOvFS9Cod0pSlG0=";
+    hash = "sha256-I1S31a1JvXFXWw4EkS40efKEE9wsQlMdjVxEJDRTzA8=";
   };
 
-  vendorHash = "sha256-yCwevuivIHZ0dns9QljiKvwws4cFknIydvfjs4Jib3s=";
+  vendorHash = "sha256-Zih5NftJMbtLYG0Sej1BaErJ8NnU25mwhl3pfqSOSxc=";
 
   excludedPackages = [ "bundle/internal" ];
 
@@ -29,6 +29,7 @@ buildGoModule rec {
     "-skip="
     + (lib.concatStringsSep "|" [
       # Need network
+      "TestConsistentDatabricksSdkVersion"
       "TestTerraformArchiveChecksums"
       "TestExpandPipelineGlobPaths"
       "TestRelativePathTranslationDefault"
