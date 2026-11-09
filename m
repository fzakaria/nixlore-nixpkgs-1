From: "Sergei Volkov" <taranarmo@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 5/8] apache-airflow: fix python3.withPackages buildEnv collisions
Date: Mon, 09 Nov 2026 22:47:49 +0000
Message-ID: <585749.patch.39c94ba4cabc@nixpkgs.nixlore.dev>
In-Reply-To: <585749@nixpkgs.nixlore.dev>
References: <585749@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/585749/commits/39c94ba4cabc2384be96a0716b270be49df21be1
X-GitHub-Login: taranarmo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Copy only the data files task-sdk reads from airflow-core's config_templates (avoiding duplicate .pyc bytecode with mismatched store paths), remove the duplicate bin/airflow from airflowCore, and re-expose apache-airflow in passthru.pythonPackages.

Fixes https://github.com/NixOS/nixpkgs/issues/587274
---
 pkgs/by-name/ap/apache-airflow/package.nix    |  4 +++-
 .../ap/apache-airflow/python-package.nix      | 22 +++++++++++++++++--
 2 files changed, 23 insertions(+), 3 deletions(-)

diff --git a/pkgs/by-name/ap/apache-airflow/package.nix b/pkgs/by-name/ap/apache-airflow/package.nix
index d715c4137ef0..5acb66bb6658 100644
--- a/pkgs/by-name/ap/apache-airflow/package.nix
+++ b/pkgs/by-name/ap/apache-airflow/package.nix
@@ -20,6 +20,8 @@ in
   # not work at all due to the unexpected version overrides
   # here.
   passthru = (previousAttrs.passthru or { }) // {
-    pythonPackages = python3.pkgs;
+    pythonPackages = python3.pkgs // {
+      inherit apache-airflow;
+    };
   };
 })
diff --git a/pkgs/by-name/ap/apache-airflow/python-package.nix b/pkgs/by-name/ap/apache-airflow/python-package.nix
index 3c215c238b59..c7f0ef70e093 100644
--- a/pkgs/by-name/ap/apache-airflow/python-package.nix
+++ b/pkgs/by-name/ap/apache-airflow/python-package.nix
@@ -223,9 +223,9 @@ buildPythonPackage (
 
         ${relaxBuildDeps}
 
-        # task-sdk needs config.yml from core subpackage
+        # task-sdk reads these data files from core relative to its own module
         mkdir -p src/airflow/config_templates
-        cp ../airflow-core/src/airflow/config_templates/* src/airflow/config_templates/
+        cp ../airflow-core/src/airflow/config_templates/{config.yml,provider_config_fallback_defaults.cfg,unit_tests.cfg} src/airflow/config_templates/
       '';
 
       build-system = [
@@ -266,6 +266,19 @@ buildPythonPackage (
         truststore
         typing-extensions
       ];
+
+      # Verify task-sdk's copied config_templates data files are present
+      installCheckPhase = ''
+        runHook preInstallCheck
+
+        ${python.interpreter} -c '
+        from airflow.sdk.configuration import _default_config_file_path
+        for name in ("config.yml", "provider_config_fallback_defaults.cfg", "unit_tests.cfg"):
+            _default_config_file_path(name)
+        '
+
+        runHook postInstallCheck
+      '';
     };
 
     airflowCore = buildPythonPackage {
@@ -369,6 +382,11 @@ buildPythonPackage (
         "starlette"
         "fastapi"
       ];
+
+      postInstall = ''
+        # Avoid colliding with apache-airflow's bin/airflow symlink in buildEnv
+        rm -rf $out/bin
+      '';
     };
   in
   {
