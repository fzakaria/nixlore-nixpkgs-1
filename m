From: "Sergey Volkov" <taranarmo@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] databricks-cli: 0.243 -> 0.244
Date: Thu, 20 Mar 2025 19:45:05 +0000
Message-ID: <391646.patch.86196fb036c8@nixpkgs.nixlore.dev>
In-Reply-To: <391646@nixpkgs.nixlore.dev>
References: <391646@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/391646/commits/86196fb036c8e471c6df456fe227836fa281bb59
X-GitHub-Login: taranarmo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/da/databricks-cli/package.nix | 10 ++++++----
 1 file changed, 6 insertions(+), 4 deletions(-)

diff --git a/pkgs/by-name/da/databricks-cli/package.nix b/pkgs/by-name/da/databricks-cli/package.nix
index a31d005657d0..c443c30e51ec 100644
--- a/pkgs/by-name/da/databricks-cli/package.nix
+++ b/pkgs/by-name/da/databricks-cli/package.nix
@@ -8,16 +8,16 @@
 
 buildGoModule rec {
   pname = "databricks-cli";
-  version = "0.243.0";
+  version = "0.244.0";
 
   src = fetchFromGitHub {
     owner = "databricks";
     repo = "cli";
     rev = "v${version}";
-    hash = "sha256-U1ZQFRPL9iYtCHJXBdgCgaE1LZgKOWdYJ1gFAsgWPI8=";
+    hash = "sha256-TGbmGAS3hS9m6CNTtHQ0N3Fz6Ei+ry06enfYtWK/xOw=";
   };
 
-  vendorHash = "sha256-InVmtV3PH75exsftC3sxz9/xt9drJPlXgRYqvqnp+yM=";
+  vendorHash = "sha256-W1tAFLSy5rX07Dkj+r+T6whbuTevpxxtakG2caUdWJQ=";
 
   excludedPackages = [
     "bundle/internal"
@@ -38,8 +38,10 @@ buildGoModule rec {
       "TestExpandPipelineGlobPaths"
       "TestRelativePathTranslationDefault"
       "TestRelativePathTranslationOverride"
-      # Use venv
+      # Use uv venv which doesn't work with nix
+      # https://github.com/astral-sh/uv/issues/4450
       "TestVenvSuccess"
+      "TestPatchWheel"
     ]);
 
   nativeCheckInputs = [
