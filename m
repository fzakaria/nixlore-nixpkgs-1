From: "Robert Andersson" <kemichal@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] nixos/prometheus: add http_config.http_headers
Date: Sun, 13 Apr 2025 09:24:21 +0000
Message-ID: <398311.patch.e98b113d0aaf@nixpkgs.nixlore.dev>
In-Reply-To: <398311@nixpkgs.nixlore.dev>
References: <398311@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/398311/commits/e98b113d0aaf4b73f02684aabd925cbab384a563
X-GitHub-Login: Kemichal
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Added missing configuration options.
https://prometheus.io/docs/prometheus/latest/configuration/configuration/#http_config
---
 .../monitoring/prometheus/default.nix         | 21 +++++++++++++++++++
 1 file changed, 21 insertions(+)

diff --git a/nixos/modules/services/monitoring/prometheus/default.nix b/nixos/modules/services/monitoring/prometheus/default.nix
index 345ed324dff1..7c94a7a3bc20 100644
--- a/nixos/modules/services/monitoring/prometheus/default.nix
+++ b/nixos/modules/services/monitoring/prometheus/default.nix
@@ -248,6 +248,22 @@ let
     };
   };
 
+  promTypes.http_header = types.submodule {
+    options = {
+      values = mkOpt (types.listOf types.str) ''
+        Header values.
+      '';
+
+      secrets = mkOpt (types.listOf types.str) ''
+        Header values. Hidden in configuration page.
+      '';
+
+      files = mkOpt (types.listOf types.path) ''
+        Files to read header values from.
+      '';
+    };
+  };
+
   promTypes.sigv4 = types.submodule {
     options = {
       region = mkOpt types.str ''
@@ -432,6 +448,11 @@ let
         Optional proxy URL.
       '';
 
+      http_headers = mkOpt (types.attrsOf promTypes.http_header) ''
+        Custom HTTP headers to be sent along with each request.
+        Headers that are set by Prometheus itself can't be overwritten.
+      '';
+
       azure_sd_configs = mkOpt (types.listOf promTypes.azure_sd_config) ''
         List of Azure service discovery configurations.
       '';
