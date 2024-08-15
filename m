From: "Andrew Morgan" <andrew@amorgan.xyz>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] open-webui: test `environmentFile` option
Date: Thu, 15 Aug 2024 11:15:18 +0000
Message-ID: <334830.patch.908c5df932dc@nixpkgs.nixlore.dev>
In-Reply-To: <334830@nixpkgs.nixlore.dev>
References: <334830@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/334830/commits/908c5df932dc4ab5aeeb0052e56d53fd81e1a379
X-GitHub-Login: anoadragon453
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Modify the tests for open-webui such that the name of the service
is set via the 'environmentFile' option, then check that the
service's name differs from the default.
---
 nixos/tests/open-webui.nix | 18 +++++++++++++++++-
 1 file changed, 17 insertions(+), 1 deletion(-)

diff --git a/nixos/tests/open-webui.nix b/nixos/tests/open-webui.nix
index f10ef1ad98fb..faf4dae671d0 100644
--- a/nixos/tests/open-webui.nix
+++ b/nixos/tests/open-webui.nix
@@ -1,6 +1,7 @@
-{ lib, ... }:
+{ config, lib, ... }:
 let
   mainPort = "8080";
+  webuiName = "NixOS Test";
 in
 {
   name = "open-webui";
@@ -18,16 +19,31 @@ in
             # Requires network connection
             RAG_EMBEDDING_MODEL = "";
           };
+
+          # Test that environment variables can be
+          # overridden through a file.
+          environmentFile = config.node.pkgs.writeText "test.env" ''
+            WEBUI_NAME="${webuiName}"
+          '';
         };
       };
   };
 
   testScript = ''
+    import json
+
     machine.start()
 
     machine.wait_for_unit("open-webui.service")
     machine.wait_for_open_port(${mainPort})
 
     machine.succeed("curl http://127.0.0.1:${mainPort}")
+
+    # Load the Web UI config JSON and parse it.
+    webui_config_json = machine.succeed("curl http://127.0.0.1:${mainPort}/api/config")
+    webui_config = json.loads(webui_config_json)
+
+    # Check that the name was overridden via the environmentFile option.
+    assert webui_config["name"] == "${webuiName} (Open WebUI)"
   '';
 }
