From: "Sarah Clark" <seclark@nextquestion.net>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/3] langgraph-cli: 0.2.10 -> 0.3.3
Date: Sat, 14 Jun 2025 18:41:24 +0000
Message-ID: <416756.patch.6ab77eec8906@nixpkgs.nixlore.dev>
In-Reply-To: <416756@nixpkgs.nixlore.dev>
References: <416756@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/416756/commits/6ab77eec8906831c6cf3a301473a8665464d7042
X-GitHub-Login: sarahec
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../python-modules/langgraph-cli/default.nix    | 17 ++++++++++++-----
 1 file changed, 12 insertions(+), 5 deletions(-)

diff --git a/pkgs/development/python-modules/langgraph-cli/default.nix b/pkgs/development/python-modules/langgraph-cli/default.nix
index 10b1f19c9454..984165df16fa 100644
--- a/pkgs/development/python-modules/langgraph-cli/default.nix
+++ b/pkgs/development/python-modules/langgraph-cli/default.nix
@@ -4,10 +4,11 @@
   fetchFromGitHub,
 
   # build-system
-  poetry-core,
+  hatchling,
 
   # dependencies
   click,
+  langgraph-sdk,
 
   # testing
   pytest-asyncio,
@@ -20,21 +21,24 @@
 
 buildPythonPackage rec {
   pname = "langgraph-cli";
-  version = "0.2.10";
+  version = "0.3.3";
   pyproject = true;
 
   src = fetchFromGitHub {
     owner = "langchain-ai";
     repo = "langgraph";
     tag = "cli==${version}";
-    hash = "sha256-gSiyFjk1lXiCv7JpX4J00WAPoMv4VsXDuCswbFhP2kY=";
+    hash = "sha256-wf3RYahpjzWjQyC2ouC74qwWfslv6prQNnvPjbmSLI4=";
   };
 
   sourceRoot = "${src.name}/libs/cli";
 
-  build-system = [ poetry-core ];
+  build-system = [ hatchling ];
 
-  dependencies = [ click ];
+  dependencies = [
+    click
+    langgraph-sdk
+  ];
 
   nativeCheckInputs = [
     pytest-asyncio
@@ -57,6 +61,9 @@ buildPythonPackage rec {
     "test_config_to_compose_watch"
     # Tests exit value, needs to happen in a passthru test
     "test_dockerfile_command_with_docker_compose"
+    # Integration test that requires a running Docker daemon
+    "test_build_command_shows_wolfi_warning"
+    "test_build_generate_proper_build_context"
   ];
 
   passthru.updateScript = gitUpdater {
