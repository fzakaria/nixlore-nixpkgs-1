From: =?utf-8?q?Robert_Sch=C3=BCtz?= <nix@dotlambda.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] ha-mqtt-discoverable-cli: 0.16.4.1 -> 0.18.0
Date: Wed, 05 Mar 2025 02:16:29 +0000
Message-ID: <387152.patch.3ed153068431@nixpkgs.nixlore.dev>
In-Reply-To: <387152@nixpkgs.nixlore.dev>
References: <387152@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/387152/commits/3ed153068431ffa50cf53679ce81fa4e0ee8cdff
X-GitHub-Login: dotlambda
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Diff: https://github.com/unixorn/ha-mqtt-discoverable-cli/compare/refs/tags/v0.16.4.1...v0.18.0

Changelog: https://github.com/unixorn/ha-mqtt-discoverable-cli/releases/tag/v0.18.0
---
 .../ha/ha-mqtt-discoverable-cli/package.nix   | 22 +++++++------------
 1 file changed, 8 insertions(+), 14 deletions(-)

diff --git a/pkgs/by-name/ha/ha-mqtt-discoverable-cli/package.nix b/pkgs/by-name/ha/ha-mqtt-discoverable-cli/package.nix
index 8007859bf840..c727bcde08c9 100644
--- a/pkgs/by-name/ha/ha-mqtt-discoverable-cli/package.nix
+++ b/pkgs/by-name/ha/ha-mqtt-discoverable-cli/package.nix
@@ -4,32 +4,26 @@
   python3,
 }:
 
-let
-  python = python3.override {
-    self = python;
-    packageOverrides = self: super: {
-      # https://github.com/unixorn/ha-mqtt-discoverable/pull/310
-      paho-mqtt = self.paho-mqtt_1;
-    };
-  };
-in
-python.pkgs.buildPythonApplication rec {
+python3.pkgs.buildPythonApplication rec {
   pname = "ha-mqtt-discoverable-cli";
-  version = "0.16.4.1";
+  version = "0.18.0";
   pyproject = true;
 
   src = fetchFromGitHub {
     owner = "unixorn";
     repo = "ha-mqtt-discoverable-cli";
     tag = "v${version}";
-    hash = "sha256-VjHsiF4HxGscG1pysxegPyM+Y18CWW06D3WezD+BLss=";
+    hash = "sha256-bPgVPj/ZfHznY0cY1ac0TlhCCdw3ZssL/E8yo0gACgQ=";
   };
 
   pythonRelaxDeps = [ "ha-mqtt-discoverable" ];
 
-  build-system = with python.pkgs; [ poetry-core ];
+  build-system = with python3.pkgs; [ poetry-core ];
 
-  dependencies = with python.pkgs; [ ha-mqtt-discoverable ];
+  dependencies = with python3.pkgs; [
+    gitlike-commands
+    ha-mqtt-discoverable
+  ];
 
   # Project has no real tests
   doCheck = false;
