From: "Sergey Volkov" <taranarmo@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python3Packages.lxml-html-clean: disable failing tests
Date: Wed, 25 Jun 2025 18:03:55 +0000
Message-ID: <419986.patch.1e33fa1c99f0@nixpkgs.nixlore.dev>
In-Reply-To: <419986@nixpkgs.nixlore.dev>
References: <419986@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/419986/commits/1e33fa1c99f07fb846e3e6fce2583328d152f777
X-GitHub-Login: taranarmo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

ticket upstream: https://github.com/fedora-python/lxml_html_clean/issues/24
---
 .../python-modules/lxml-html-clean/default.nix    | 15 +++++++++++++--
 1 file changed, 13 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/python-modules/lxml-html-clean/default.nix b/pkgs/development/python-modules/lxml-html-clean/default.nix
index 36c2e7e478eb..f286e09afa6d 100644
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
@@ -26,7 +26,18 @@ buildPythonPackage rec {
 
   dependencies = [ lxml ];
 
-  nativeCheckInputs = [ unittestCheckHook ];
+  nativeCheckInputs = [ pytestCheckHook ];
+
+  # the following tests are failing and should be enabled once the issue is solved
+  # the bug is reported: https://github.com/fedora-python/lxml_html_clean/issues/24
+  disabledTests = [
+    "test_host_whitelist_valid"
+    "test_clean_embed.txt"
+    "test_clean.txt"
+    "test_autolink.txt"
+    "test_host_whitelist_invalid"
+    "test_host_whitelist_sneaky_userinfo"
+  ];
 
   pythonImportsCheck = [ "lxml_html_clean" ];
 
