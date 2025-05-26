From: "Gaetan Lepage" <gaetan@glepage.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] python3Packages.textual: Skip failing tests
Date: Mon, 26 May 2025 17:39:53 +0000
Message-ID: <411181.patch.0f5571ff2724@nixpkgs.nixlore.dev>
In-Reply-To: <411181@nixpkgs.nixlore.dev>
References: <411181@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/411181/commits/0f5571ff272416ec1839fb3ebf8dfde29b84c05d
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

https://github.com/Textualize/textual/issues/5868
---
 pkgs/development/python-modules/textual/default.nix | 6 ++++++
 1 file changed, 6 insertions(+)

diff --git a/pkgs/development/python-modules/textual/default.nix b/pkgs/development/python-modules/textual/default.nix
index 30396df98ae1..4642d29e4d94 100644
--- a/pkgs/development/python-modules/textual/default.nix
+++ b/pkgs/development/python-modules/textual/default.nix
@@ -77,6 +77,12 @@ buildPythonPackage rec {
   disabledTests = [
     # Assertion issues
     "test_textual_env_var"
+
+    # Fail since tree-sitter-markdown was updated to 0.5.0
+    # ValueError: Incompatible Language version 15. Must be between 13 and 14
+    # https://github.com/Textualize/textual/issues/5868
+    "test_setting_builtin_language_via_attribute"
+    "test_setting_builtin_language_via_constructor"
   ];
 
   pytestFlagsArray = [
