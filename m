From: "Sergei Volkov" <taranarmo@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 6/8] apache-airflow: add passthru.tests.python-with-packages
Date: Mon, 09 Nov 2026 22:47:50 +0000
Message-ID: <585749.patch.85635a2fed7a@nixpkgs.nixlore.dev>
In-Reply-To: <585749@nixpkgs.nixlore.dev>
References: <585749@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/585749/commits/85635a2fed7a3c54a5f3507d5cd469b1b1161ac6
X-GitHub-Login: taranarmo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/ap/apache-airflow/package.nix | 17 +++++++++++++++++
 1 file changed, 17 insertions(+)

diff --git a/pkgs/by-name/ap/apache-airflow/package.nix b/pkgs/by-name/ap/apache-airflow/package.nix
index 5acb66bb6658..28b03d02f432 100644
--- a/pkgs/by-name/ap/apache-airflow/package.nix
+++ b/pkgs/by-name/ap/apache-airflow/package.nix
@@ -1,5 +1,6 @@
 {
   python3,
+  runCommand,
 
   # Extra airflow providers to enable
   enabledProviders ? [ ],
@@ -23,5 +24,21 @@ in
     pythonPackages = python3.pkgs // {
       inherit apache-airflow;
     };
+    tests = (previousAttrs.passthru.tests or { }) // {
+      python-with-packages =
+        let
+          pythonEnv = python3.withPackages (_: [ apache-airflow ]);
+        in
+        runCommand "apache-airflow-python-with-packages-test" { } ''
+          HOME=$(mktemp -d) ${pythonEnv}/bin/python -c '
+          from airflow.sdk.configuration import conf
+          conf.load_test_config()
+          from airflow.config_templates.airflow_local_settings import DEFAULT_LOGGING_CONFIG
+          assert DEFAULT_LOGGING_CONFIG
+          '
+          HOME=$(mktemp -d) ${pythonEnv}/bin/airflow version
+          touch $out
+        '';
+    };
   };
 })
