From: "Peder Bergebakken Sundt" <pbsds@hotmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] python313Packages.mrsqm: add updateScript
Date: Mon, 03 Mar 2025 00:34:33 +0000
Message-ID: <386524.patch.14518fc5aaa9@nixpkgs.nixlore.dev>
In-Reply-To: <386524@nixpkgs.nixlore.dev>
References: <386524@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/386524/commits/14518fc5aaa95d44d402e000b04eefdb326eacc5
X-GitHub-Login: pbsds
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This is to try and prevent downgrade come next python-updates
---
 pkgs/development/python-modules/mrsqm/default.nix | 8 ++++++++
 1 file changed, 8 insertions(+)

diff --git a/pkgs/development/python-modules/mrsqm/default.nix b/pkgs/development/python-modules/mrsqm/default.nix
index 9133b0fe4910..33b4b044dd3b 100644
--- a/pkgs/development/python-modules/mrsqm/default.nix
+++ b/pkgs/development/python-modules/mrsqm/default.nix
@@ -11,6 +11,7 @@
   pip,
   setuptools,
   pytestCheckHook,
+  nix-update-script,
 }:
 
 buildPythonPackage rec {
@@ -63,6 +64,13 @@ buildPythonPackage rec {
 
   pythonImportsCheck = [ "mrsqm" ];
 
+  passthru.updateScript = nix-update-script {
+    extraArgs = [
+      "--version-regex"
+      "v\\.(.*)"
+    ];
+  };
+
   meta = {
     description = "MrSQM (Multiple Representations Sequence Miner) is a time series classifier";
     homepage = "https://pypi.org/project/mrsqm";
