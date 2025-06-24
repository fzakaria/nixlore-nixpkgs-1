From: "Arjan Schrijver" <github@anymore.nl>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python313Packages.lxml-html-clean: disable failing tests
Date: Tue, 24 Jun 2025 10:46:17 +0000
Message-ID: <419520.patch.86cd37ac4ae6@nixpkgs.nixlore.dev>
In-Reply-To: <419520@nixpkgs.nixlore.dev>
References: <419520@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/419520/commits/86cd37ac4ae6c7a977aa125ef9e19dd715cf3e84
X-GitHub-Login: arjan-s
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../python-modules/lxml-html-clean/default.nix      | 13 +++++++++++--
 1 file changed, 11 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/python-modules/lxml-html-clean/default.nix b/pkgs/development/python-modules/lxml-html-clean/default.nix
index 36c2e7e478eb..63eb89997555 100644
--- a/pkgs/development/python-modules/lxml-html-clean/default.nix
+++ b/pkgs/development/python-modules/lxml-html-clean/default.nix
@@ -3,7 +3,7 @@
   buildPythonPackage,
   fetchFromGitHub,
   lxml,
-  unittestCheckHook,
+  pytestCheckHook,
   pythonOlder,
   setuptools,
 }:
@@ -26,7 +26,16 @@ buildPythonPackage rec {
 
   dependencies = [ lxml ];
 
-  nativeCheckInputs = [ unittestCheckHook ];
+  nativeCheckInputs = [ pytestCheckHook ];
+
+  disabledTests = [
+    # these tests fail with libxml >= 2.13
+    # https://github.com/NixOS/nixpkgs/issues/418689
+    # upstream: https://github.com/fedora-python/lxml_html_clean/issues/24
+    "test_host_whitelist_invalid"
+    "test_host_whitelist_sneaky_userinfo"
+    "test_host_whitelist_valid"
+  ];
 
   pythonImportsCheck = [ "lxml_html_clean" ];
 
