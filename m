From: "Martin Weinelt" <hexa@darmstadt.ccc.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 09/26] nixosTests.amazon-cloudwatch-agent: migrate to runTest
Date: Thu, 13 Mar 2025 22:58:57 +0000
Message-ID: <389675.patch.430ea8553b30@nixpkgs.nixlore.dev>
In-Reply-To: <389675@nixpkgs.nixlore.dev>
References: <389675@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/389675/commits/430ea8553b307c0287574e31948d575e88ba339b
X-GitHub-Login: mweinelt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Part Of #386873
---
 nixos/tests/all-tests.nix               |   2 +-
 nixos/tests/amazon-cloudwatch-agent.nix | 150 ++++++++++++------------
 2 files changed, 75 insertions(+), 77 deletions(-)

diff --git a/nixos/tests/all-tests.nix b/nixos/tests/all-tests.nix
index 644f0af36037..3dc4798e7303 100644
--- a/nixos/tests/all-tests.nix
+++ b/nixos/tests/all-tests.nix
@@ -162,7 +162,7 @@ in {
   alloy = runTest ./alloy.nix;
   allTerminfo = runTest ./all-terminfo.nix;
   alps = runTest ./alps.nix;
-  amazon-cloudwatch-agent = handleTest ./amazon-cloudwatch-agent.nix {};
+  amazon-cloudwatch-agent = runTest ./amazon-cloudwatch-agent.nix;
   amazon-init-shell = handleTest ./amazon-init-shell.nix {};
   amazon-ssm-agent = handleTest ./amazon-ssm-agent.nix {};
   amd-sev = runTest ./amd-sev.nix;
diff --git a/nixos/tests/amazon-cloudwatch-agent.nix b/nixos/tests/amazon-cloudwatch-agent.nix
index 199f74c9b2a6..ecb4e7c8c8d1 100644
--- a/nixos/tests/amazon-cloudwatch-agent.nix
+++ b/nixos/tests/amazon-cloudwatch-agent.nix
@@ -1,92 +1,90 @@
-import ./make-test-python.nix (
-  { lib, pkgs, ... }:
-  let
-    # See https://docs.aws.amazon.com/sdkref/latest/guide/file-format.html.
-    iniFormat = pkgs.formats.ini { };
+{ pkgs, ... }:
+let
+  # See https://docs.aws.amazon.com/sdkref/latest/guide/file-format.html.
+  iniFormat = pkgs.formats.ini { };
 
-    region = "ap-northeast-1";
-    sharedConfigurationDefaultProfile = "default";
-    sharedConfigurationFile = iniFormat.generate "config" {
-      "${sharedConfigurationDefaultProfile}" = {
-        region = region;
-      };
+  region = "ap-northeast-1";
+  sharedConfigurationDefaultProfile = "default";
+  sharedConfigurationFile = iniFormat.generate "config" {
+    "${sharedConfigurationDefaultProfile}" = {
+      region = region;
     };
-    sharedCredentialsFile = iniFormat.generate "credentials" {
-      "${sharedConfigurationDefaultProfile}" = {
-        aws_access_key_id = "placeholder";
-        aws_secret_access_key = "placeholder";
-        aws_session_token = "placeholder";
-      };
+  };
+  sharedCredentialsFile = iniFormat.generate "credentials" {
+    "${sharedConfigurationDefaultProfile}" = {
+      aws_access_key_id = "placeholder";
+      aws_secret_access_key = "placeholder";
+      aws_session_token = "placeholder";
     };
-    sharedConfigurationDirectory = pkgs.runCommand ".aws" { } ''
-      mkdir $out
+  };
+  sharedConfigurationDirectory = pkgs.runCommand ".aws" { } ''
+    mkdir $out
 
-      cp ${sharedConfigurationFile} $out/config
-      cp ${sharedCredentialsFile} $out/credentials
-    '';
-  in
-  {
-    name = "amazon-cloudwatch-agent";
+    cp ${sharedConfigurationFile} $out/config
+    cp ${sharedCredentialsFile} $out/credentials
+  '';
+in
+{
+  name = "amazon-cloudwatch-agent";
 
-    nodes.machine =
-      { config, pkgs, ... }:
-      {
-        services.amazon-cloudwatch-agent = {
-          enable = true;
-          commonConfiguration = {
-            credentials = {
-              shared_credential_profile = sharedConfigurationDefaultProfile;
-              shared_credential_file = "${sharedConfigurationDirectory}/credentials";
-            };
+  nodes.machine =
+    { config, pkgs, ... }:
+    {
+      services.amazon-cloudwatch-agent = {
+        enable = true;
+        commonConfiguration = {
+          credentials = {
+            shared_credential_profile = sharedConfigurationDefaultProfile;
+            shared_credential_file = "${sharedConfigurationDirectory}/credentials";
           };
-          configuration = {
-            agent = {
-              # Required despite documentation saying the agent ignores it in "onPremise" mode.
-              region = region;
+        };
+        configuration = {
+          agent = {
+            # Required despite documentation saying the agent ignores it in "onPremise" mode.
+            region = region;
 
-              # Show debug logs and write to a file for interactive debugging.
-              debug = true;
-              logfile = "/var/log/amazon-cloudwatch-agent/amazon-cloudwatch-agent.log";
-            };
-            logs = {
-              logs_collected = {
-                files = {
-                  collect_list = [
-                    {
-                      file_path = "/var/log/amazon-cloudwatch-agent/amazon-cloudwatch-agent.log";
-                      log_group_name = "/var/log/amazon-cloudwatch-agent/amazon-cloudwatch-agent.log";
-                      log_stream_name = "{local_hostname}";
-                    }
-                  ];
-                };
+            # Show debug logs and write to a file for interactive debugging.
+            debug = true;
+            logfile = "/var/log/amazon-cloudwatch-agent/amazon-cloudwatch-agent.log";
+          };
+          logs = {
+            logs_collected = {
+              files = {
+                collect_list = [
+                  {
+                    file_path = "/var/log/amazon-cloudwatch-agent/amazon-cloudwatch-agent.log";
+                    log_group_name = "/var/log/amazon-cloudwatch-agent/amazon-cloudwatch-agent.log";
+                    log_stream_name = "{local_hostname}";
+                  }
+                ];
               };
             };
-            traces = {
-              local_mode = true;
-              traces_collected = {
-                xray = { };
-              };
+          };
+          traces = {
+            local_mode = true;
+            traces_collected = {
+              xray = { };
             };
           };
-          mode = "onPremise";
         };
-
-        # Keep the runtime directory for interactive debugging.
-        systemd.services.amazon-cloudwatch-agent.serviceConfig.RuntimeDirectoryPreserve = true;
+        mode = "onPremise";
       };
 
-    testScript = ''
-      start_all()
+      # Keep the runtime directory for interactive debugging.
+      systemd.services.amazon-cloudwatch-agent.serviceConfig.RuntimeDirectoryPreserve = true;
+    };
+
+  testScript = ''
+    start_all()
 
-      machine.wait_for_unit("amazon-cloudwatch-agent.service")
+    machine.wait_for_unit("amazon-cloudwatch-agent.service")
 
-      machine.wait_for_file("/run/amazon-cloudwatch-agent/amazon-cloudwatch-agent.pid")
-      machine.wait_for_file("/run/amazon-cloudwatch-agent/amazon-cloudwatch-agent.toml")
-      # "config-translator" omits this file if no trace configurations are specified.
-      #
-      # See https://github.com/aws/amazon-cloudwatch-agent/issues/1320.
-      machine.wait_for_file("/run/amazon-cloudwatch-agent/amazon-cloudwatch-agent.yaml")
-      machine.wait_for_file("/run/amazon-cloudwatch-agent/env-config.json")
-    '';
-  }
-)
+    machine.wait_for_file("/run/amazon-cloudwatch-agent/amazon-cloudwatch-agent.pid")
+    machine.wait_for_file("/run/amazon-cloudwatch-agent/amazon-cloudwatch-agent.toml")
+    # "config-translator" omits this file if no trace configurations are specified.
+    #
+    # See https://github.com/aws/amazon-cloudwatch-agent/issues/1320.
+    machine.wait_for_file("/run/amazon-cloudwatch-agent/amazon-cloudwatch-agent.yaml")
+    machine.wait_for_file("/run/amazon-cloudwatch-agent/env-config.json")
+  '';
+}
