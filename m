From: =?utf-8?q?Robert_Sch=C3=BCtz?= <nix@dotlambda.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python3Packages.azure-eventhub: add updateScript
Date: Mon, 26 May 2025 06:36:56 +0000
Message-ID: <411027.patch.7e55141d371a@nixpkgs.nixlore.dev>
In-Reply-To: <411027@nixpkgs.nixlore.dev>
References: <411027@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/411027/commits/7e55141d371a4fdd945871d710b742dc2c12286b
X-GitHub-Login: dotlambda
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/azure-eventhub/default.nix | 5 +++++
 1 file changed, 5 insertions(+)

diff --git a/pkgs/development/python-modules/azure-eventhub/default.nix b/pkgs/development/python-modules/azure-eventhub/default.nix
index 5f4c8615ddf8..1cfda2439a9e 100644
--- a/pkgs/development/python-modules/azure-eventhub/default.nix
+++ b/pkgs/development/python-modules/azure-eventhub/default.nix
@@ -3,6 +3,7 @@
   azure-core,
   buildPythonPackage,
   fetchFromGitHub,
+  gitUpdater,
   setuptools,
   typing-extensions,
 }:
@@ -36,6 +37,10 @@ buildPythonPackage rec {
     "azure.eventhub.aio"
   ];
 
+  passthru = {
+    updateScript = gitUpdater { rev-prefix = "azure.eventhub."; };
+  };
+
   meta = with lib; {
     description = "Microsoft Azure Event Hubs Client Library for Python";
     homepage = "https://github.com/Azure/azure-sdk-for-python/tree/master/sdk/eventhub/azure-eventhub";
