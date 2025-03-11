From: "Sergey Volkov" <taranarmo@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] databricks-cli: 0.237 -> 0.243
Date: Tue, 11 Mar 2025 10:47:07 +0000
Message-ID: <388951.patch.9afb1a475368@nixpkgs.nixlore.dev>
In-Reply-To: <388951@nixpkgs.nixlore.dev>
References: <388951@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/388951/commits/9afb1a4753687cd8f46ba1fa45f47ad5e0937062
X-GitHub-Login: taranarmo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/da/databricks-cli/package.nix | 18 +++++++++++++-----
 1 file changed, 13 insertions(+), 5 deletions(-)

diff --git a/pkgs/by-name/da/databricks-cli/package.nix b/pkgs/by-name/da/databricks-cli/package.nix
index b4d80becdd75..6f2a8937ad13 100644
--- a/pkgs/by-name/da/databricks-cli/package.nix
+++ b/pkgs/by-name/da/databricks-cli/package.nix
@@ -8,18 +8,22 @@
 
 buildGoModule rec {
   pname = "databricks-cli";
-  version = "0.237.0";
+  version = "0.243.0";
 
   src = fetchFromGitHub {
     owner = "databricks";
     repo = "cli";
     rev = "v${version}";
-    hash = "sha256-dGhEOghGs0Fif1/6Yfyy+aMzY+/ougl7GiPh3AikE1c=";
+    hash = "sha256-U1ZQFRPL9iYtCHJXBdgCgaE1LZgKOWdYJ1gFAsgWPI8=";
   };
 
-  vendorHash = "sha256-GYgbZ8JdQXEOYCAxrloHccA0eS02hs9NTMRfD+hakks=";
+  vendorHash = "sha256-InVmtV3PH75exsftC3sxz9/xt9drJPlXgRYqvqnp+yM=";
 
-  excludedPackages = [ "bundle/internal" ];
+  excludedPackages = [
+    "bundle/internal"
+    "acceptance"
+    "integration"
+  ];
 
   postBuild = ''
     mv "$GOPATH/bin/cli" "$GOPATH/bin/databricks"
@@ -34,6 +38,8 @@ buildGoModule rec {
       "TestExpandPipelineGlobPaths"
       "TestRelativePathTranslationDefault"
       "TestRelativePathTranslationOverride"
+      # Use venv
+      "TestVenvSuccess"
     ]);
 
   nativeCheckInputs = [
@@ -58,6 +64,8 @@ buildGoModule rec {
     homepage = "https://github.com/databricks/cli";
     changelog = "https://github.com/databricks/cli/releases/tag/v${version}";
     license = licenses.databricks;
-    maintainers = with maintainers; [ kfollesdal ];
+    maintainers = with maintainers; [
+      kfollesdal
+    ];
   };
 }
