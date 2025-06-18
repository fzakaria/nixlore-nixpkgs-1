From: "dramforever" <dramforever@live.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/3] python3Packages.dtschema: Add nix-update-script
Date: Wed, 18 Jun 2025 05:55:13 +0000
Message-ID: <417747.patch.1ff4a61895fd@nixpkgs.nixlore.dev>
In-Reply-To: <417747@nixpkgs.nixlore.dev>
References: <417747@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/417747/commits/1ff4a61895fd069ccd12a370873a100faac75a27
X-GitHub-Login: dramforever
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/dtschema/default.nix | 3 +++
 1 file changed, 3 insertions(+)

diff --git a/pkgs/development/python-modules/dtschema/default.nix b/pkgs/development/python-modules/dtschema/default.nix
index e696414704fb..bed6d0887eb3 100644
--- a/pkgs/development/python-modules/dtschema/default.nix
+++ b/pkgs/development/python-modules/dtschema/default.nix
@@ -1,6 +1,7 @@
 {
   stdenv,
   lib,
+  nix-update-script,
   buildPythonPackage,
   fetchFromGitHub,
   jsonschema,
@@ -44,6 +45,8 @@ buildPythonPackage rec {
 
   pythonImportsCheck = [ "dtschema" ];
 
+  passthru.updateScript = nix-update-script { };
+
   meta = with lib; {
     description = "Tooling for devicetree validation using YAML and jsonschema";
     homepage = "https://github.com/devicetree-org/dt-schema/";
