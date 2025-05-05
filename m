From: =?utf-8?q?Attila_Ol=C3=A1h?= <attila@dorn.haus>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python312Packages.blocksat-cli: add missing dependency
Date: Mon, 05 May 2025 20:50:13 +0000
Message-ID: <404486.patch.a9c1658fdca0@nixpkgs.nixlore.dev>
In-Reply-To: <404486@nixpkgs.nixlore.dev>
References: <404486@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/404486/commits/a9c1658fdca094c63efc604beeeb25f156021e4f
X-GitHub-Login: attilaolah
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../python-modules/blocksat-cli/default.nix           | 11 +++++++++++
 1 file changed, 11 insertions(+)

diff --git a/pkgs/development/python-modules/blocksat-cli/default.nix b/pkgs/development/python-modules/blocksat-cli/default.nix
index c283bdd70d81..c0d8fefe68d7 100644
--- a/pkgs/development/python-modules/blocksat-cli/default.nix
+++ b/pkgs/development/python-modules/blocksat-cli/default.nix
@@ -29,6 +29,12 @@ buildPythonPackage rec {
     hash = "sha256-7lSK9IGu/K03xSDxZv+BSTJwLrQoHs+POBq/ixYTVR4=";
   };
 
+  # Upstream setup.py installs both the CLI and GUI versions.
+  # To pull only the required dependencyes, either setup_cli.py or setup_gui.py should be used.
+  postPatch = ''
+    mv setup_cli.py setup.py
+  '';
+
   pythonRelaxDeps = [ "pyasyncore" ];
 
   build-system = [ setuptools ];
@@ -48,8 +54,13 @@ buildPythonPackage rec {
     "test_monitor_get_stats"
     "test_monitor_update_with_reporting_enabled"
     "test_erasure_recovery"
+    # Non-NixOS package managers are not present in the build environment.
+    "test_parse_upgradable_list_apt"
+    "test_parse_upgradable_list_dnf"
   ];
 
+  disabledTestPaths = [ "blocksatgui/tests/" ];
+
   pythonImportsCheck = [ "blocksatcli" ];
 
   meta = with lib; {
