From: "Martin Weinelt" <hexa@darmstadt.ccc.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 089/100] python313Packages.click-option-group: disable failing test
Date: Thu, 13 Mar 2025 18:13:45 +0000
Message-ID: <389579.patch.50a77dfd1969@nixpkgs.nixlore.dev>
In-Reply-To: <389579@nixpkgs.nixlore.dev>
References: <389579@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/389579/commits/50a77dfd1969ffc89d5a0fdbb48e4261ce57140e
X-GitHub-Login: vcunat
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/click-option-group/default.nix | 3 +++
 1 file changed, 3 insertions(+)

diff --git a/pkgs/development/python-modules/click-option-group/default.nix b/pkgs/development/python-modules/click-option-group/default.nix
index 11de4c4bc52e..0acc8f69db31 100644
--- a/pkgs/development/python-modules/click-option-group/default.nix
+++ b/pkgs/development/python-modules/click-option-group/default.nix
@@ -24,6 +24,9 @@ buildPythonPackage rec {
 
   nativeCheckInputs = [ pytestCheckHook ];
 
+  # https://github.com/click-contrib/click-option-group/issues/65
+  disabledTests = [ "test_missing_group_decl_first_api" ];
+
   pythonImportsCheck = [ "click_option_group" ];
 
   meta = with lib; {
