From: "Fabian Affolter" <mail@fabian-affolter.ch>
To: nixpkgs@nixlore.dev
Subject: [PATCH 4/4] python312Packages.es-client: 8.14.4 -> 8.15.0
Date: Fri, 16 Aug 2024 22:28:34 +0000
Message-ID: <335257.patch.68d6d53a9b7d@nixpkgs.nixlore.dev>
In-Reply-To: <335257@nixpkgs.nixlore.dev>
References: <335257@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/335257/commits/68d6d53a9b7d2d98431e1b84b8c87dc53b6ace0a
X-GitHub-Login: fabaff
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Diff: untergeek/es_client@refs/tags/v8.14.4...v8.15.0

Changelog: https://github.com/untergeek/es_client/releases/tag/v8.15.0
---
 pkgs/development/python-modules/es-client/default.nix | 6 ++++--
 1 file changed, 4 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/python-modules/es-client/default.nix b/pkgs/development/python-modules/es-client/default.nix
index f997ff471ef9..e6dcd6990db3 100644
--- a/pkgs/development/python-modules/es-client/default.nix
+++ b/pkgs/development/python-modules/es-client/default.nix
@@ -21,7 +21,7 @@
 
 buildPythonPackage rec {
   pname = "es-client";
-  version = "8.14.4";
+  version = "8.15.0";
   pyproject = true;
 
   disabled = pythonOlder "3.8";
@@ -30,7 +30,7 @@ buildPythonPackage rec {
     owner = "untergeek";
     repo = "es_client";
     rev = "refs/tags/v${version}";
-    hash = "sha256-CJhiSDmIlhTWV7LLWd2ZCzuj5cWXwgh0lkKJvhmaDFw=";
+    hash = "sha256-NgOwIbH7m120lxilxxXeB6Uz1XRmEH+rnjyAHkU9oLk=";
   };
 
   pythonRelaxDeps = true;
@@ -69,6 +69,8 @@ buildPythonPackage rec {
     "test_multiple_hosts_raises"
     "test_non_dict_passed"
     "test_skip_version_check"
+    # Test wants to handle credentials
+    "test_logging_options_from_config_file"
     # es_client.exceptions.ConfigurationError: Must populate both username and password, or leave both empty
     "test_exit_if_not_master "
   ];
