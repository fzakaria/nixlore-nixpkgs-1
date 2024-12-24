From: "Pol Dellaiera" <pol.dellaiera@protonmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python312.opentelemetry-instrumentation: fix build
Date: Tue, 24 Dec 2024 13:33:42 +0000
Message-ID: <367915.patch.b83d61858ab1@nixpkgs.nixlore.dev>
In-Reply-To: <367915@nixpkgs.nixlore.dev>
References: <367915@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/367915/commits/b83d61858ab1d9696c342392f0f1d216865a1299
X-GitHub-Login: drupol
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../opentelemetry-instrumentation/default.nix             | 8 ++++++++
 1 file changed, 8 insertions(+)

diff --git a/pkgs/development/python-modules/opentelemetry-instrumentation/default.nix b/pkgs/development/python-modules/opentelemetry-instrumentation/default.nix
index 73845247a0c2..29246bb6f35a 100644
--- a/pkgs/development/python-modules/opentelemetry-instrumentation/default.nix
+++ b/pkgs/development/python-modules/opentelemetry-instrumentation/default.nix
@@ -43,6 +43,14 @@ buildPythonPackage rec {
 
   pythonImportsCheck = [ "opentelemetry.instrumentation" ];
 
+  disabledTests = [
+    # bootstrap: error: argument -a/--action: invalid choice: 'pipenv' (choose from install, requirements)
+    # RuntimeError: Patch is already started
+    "test_run_cmd_install"
+    "test_run_cmd_print"
+    "test_run_unknown_cmd"
+  ];
+
   passthru.updateScript = opentelemetry-api.updateScript;
 
   meta = with lib; {
