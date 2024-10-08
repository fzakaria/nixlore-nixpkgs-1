From: "seth" <getchoo@tuta.io>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python312Packages.apprise: don't use python-xdist
Date: Tue, 08 Oct 2024 02:46:22 +0000
Message-ID: <347214.patch.0305c5117846@nixpkgs.nixlore.dev>
In-Reply-To: <347214@nixpkgs.nixlore.dev>
References: <347214@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/347214/commits/0305c51178462e48f34fad8de52ffbc53b7519dd
X-GitHub-Login: getchoo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../python-modules/apprise/default.nix        | 25 -------------------
 1 file changed, 25 deletions(-)

diff --git a/pkgs/development/python-modules/apprise/default.nix b/pkgs/development/python-modules/apprise/default.nix
index 53a0835bc635..95b77a94b673 100644
--- a/pkgs/development/python-modules/apprise/default.nix
+++ b/pkgs/development/python-modules/apprise/default.nix
@@ -11,7 +11,6 @@
   markdown,
   paho-mqtt,
   pytest-mock,
-  pytest-xdist,
   pytestCheckHook,
   pythonOlder,
   pyyaml,
@@ -53,33 +52,9 @@ buildPythonPackage rec {
     gntp
     paho-mqtt
     pytest-mock
-    pytest-xdist
     pytestCheckHook
   ];
 
-  disabledTests = [
-    "test_apprise_cli_nux_env"
-    # Nondeterministic. Fails with `assert 0 == 1`
-    "test_notify_emoji_general"
-    "test_plugin_mqtt_general"
-    # Nondeterministic. Fails with `assert 3 == 2`
-    "test_plugin_matrix_transaction_ids_api_v3"
-    # Nondeterministic. Fails with `IndexError`
-    # https://github.com/NixOS/nixpkgs/issues/346894
-    "test_plugin_wxpusher_result_set"
-    # Nondeterministic. Fails with `AssertionError`
-    "test_plugin_xbmc_kodi_urls"
-    # Nondeterministic. Fails with `AssertionError`
-    "test_plugin_zulip_urls"
-  ];
-
-  disabledTestPaths = [
-    # AttributeError: module 'apprise.plugins' has no attribute 'NotifyBulkSMS'
-    "test/test_plugin_bulksms.py"
-    # Nondeterministic. Multiple tests will fail with `AssertionError`
-    "test/test_plugin_workflows.py"
-  ];
-
   postInstall = ''
     installManPage packaging/man/apprise.1
   '';
