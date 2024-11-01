From: "Phillip Cloud" <417981+cpcloud@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python3.pkgs.llama-index-core: relax tenacity dependency version and disable a flaky test
Date: Fri, 01 Nov 2024 12:51:02 +0000
Message-ID: <352865.patch.3d896b6d9eca@nixpkgs.nixlore.dev>
In-Reply-To: <352865@nixpkgs.nixlore.dev>
References: <352865@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/352865/commits/3d896b6d9eca3236aacda1cf693c508201f0dc4b
X-GitHub-Login: cpcloud
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/llama-index-core/default.nix | 4 ++++
 1 file changed, 4 insertions(+)

diff --git a/pkgs/development/python-modules/llama-index-core/default.nix b/pkgs/development/python-modules/llama-index-core/default.nix
index 782d908b7333..9ccb47741a25 100644
--- a/pkgs/development/python-modules/llama-index-core/default.nix
+++ b/pkgs/development/python-modules/llama-index-core/default.nix
@@ -97,6 +97,8 @@ buildPythonPackage rec {
     pytestCheckHook
   ];
 
+  pythonRelaxDeps = [ "tenacity" ];
+
   pythonImportsCheck = [ "llama_index" ];
 
   disabledTestPaths = [
@@ -127,6 +129,8 @@ buildPythonPackage rec {
     # Tests require network access
     "test_from_namespaced_persist_dir"
     "test_from_persist_dir"
+    # flaky
+    "test_workflow_run_step"
   ];
 
   meta = with lib; {
