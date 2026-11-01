From: "Nicolas Benes" <nbenes.gh@xandea.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python3Packages.consul: 1.7.1 -> 1.9.0
Date: Sun, 01 Nov 2026 14:48:50 +0000
Message-ID: <581789.patch.2432ad564117@nixpkgs.nixlore.dev>
In-Reply-To: <581789@nixpkgs.nixlore.dev>
References: <581789@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/581789/commits/2432ad5641170c8d2648eab102c6e26b8ee39ff3
X-GitHub-Login: panicgh
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
Message-ID: <20261101144850.gUZZfTpMnEUL6ElJXw_50A1FG1wj-ISlubGyVg83ZRo@z>

https://github.com/criteo/py-consul/releases/tag/v1.8.0
https://github.com/criteo/py-consul/releases/tag/v1.9.0
---
 .../python-modules/consul/default.nix         | 93 +++----------------
 .../consul/disable-docker-tests.patch         | 19 +++-
 2 files changed, 31 insertions(+), 81 deletions(-)

diff --git a/pkgs/development/python-modules/consul/default.nix b/pkgs/development/python-modules/consul/default.nix
index bac1c1db892c..bf5a4a454d08 100644
--- a/pkgs/development/python-modules/consul/default.nix
+++ b/pkgs/development/python-modules/consul/default.nix
@@ -2,116 +2,53 @@
   lib,
   buildPythonPackage,
   fetchFromGitHub,
-  fetchpatch,
   setuptools,
+  setuptools-scm,
   requests,
   pytestCheckHook,
   aiohttp,
   pytest-asyncio,
   pytest-cov-stub,
-  python,
 }:
 
-buildPythonPackage rec {
+buildPythonPackage (finalAttrs: {
   pname = "py-consul";
-  version = "1.7.1";
+  version = "1.9.0";
   pyproject = true;
 
   src = fetchFromGitHub {
     owner = "criteo";
     repo = "py-consul";
-    tag = "v${version}";
-    hash = "sha256-DpGSiwpxAF1kCraRFl6XPJ1eSzvR6Rdq8PkK30J/vA0=";
+    tag = "v${finalAttrs.version}";
+    hash = "sha256-ZL+DKK/sFXw142KAatwC8Tpor29+L8ruXqJa7SOlvwc=";
   };
 
   patches = [
-    (fetchpatch {
-      url = "https://salsa.debian.org/python-team/packages/python-consul/-/raw/master/debian/patches/avoir-usr-requirements.txt.patch";
-      hash = "sha256-lB9Irzuc2IpbQOIP/C3JQ4iYqugf1U6CVlAEXrrFUfI=";
-    })
-
-    # conftest.py always imports docker, even if related tests are disabled
+    # conftest.py always imports docker and skip all tests that would use it
     ./disable-docker-tests.patch
   ];
 
   build-system = [
     setuptools
+    setuptools-scm
   ];
 
   dependencies = [
     requests
-    aiohttp
   ];
 
-  # Exclude sphinx config from installation
-  postInstall = ''
-    rm -r $out/${python.sitePackages}/docs
-  '';
+  optional-dependencies = {
+    asyncio = [
+      aiohttp
+    ];
+  };
 
   nativeCheckInputs = [
     pytestCheckHook
     pytest-asyncio
     pytest-cov-stub
-  ];
-
-  # Most tests want to run a consul docker container ("hashicorp/consul:{version}" in conftest.py)
-  # See also https://salsa.debian.org/python-team/packages/python-consul/-/blob/936c1d9ce3acaac3fa2b6e9384102e843adbbe0b/debian/rules
-  disabledTests = [
-    "test_acl_token_permission_denied"
-    "test_acl_token_list"
-    "test_acl_token_read"
-    "test_acl_token_create"
-    "test_acl_token_clone"
-    "test_acl_token_update"
-    "test_acl_policy_list"
-    "test_acl_policy_read"
-    "test_agent_checks"
-    "test_service_multi_check"
-    "test_service_dereg_issue_156"
-    "test_agent_checks_service_id"
-    "test_agent_register_check_no_service_id"
-    "test_agent_register_enable_tag_override"
-    "test_agent_service_maintenance"
-    "test_agent_node_maintenance"
-    "test_agent_members"
-    "test_agent_self"
-    "test_agent_services"
-    "test_coordinate"
-    "test_event"
-    "test_event_targeted"
-    "test_health_service"
-    "test_health_state"
-    "test_health_service"
-    "test_health_state"
-    "test_health_node"
-    "test_health_checks"
-    "test_kv"
-    "test_kv_wait"
-    "test_kv_encoding"
-    "test_kv_put_cas"
-    "test_kv_put_flags"
-    "test_kv_recurse"
-    "test_kv_delete"
-    "test_kv_delete_cas"
-    "test_kv_acquire_release"
-    "test_kv_keys_only"
-    "test_kv_acquire_release"
-    "test_kv_keys_only"
-    "test_operator"
-    "test_session"
-    "test_session_delete_ttl_renew"
-    "test_status_leader"
-    "test_status_peers"
-    "test_transaction"
-    "test_consul_ctor"
-    "test_acl_token_delete"
-    "test_acl_templated_policy_list"
-    "test_acl_templated_policy_preview"
-    "test_acl_templated_policy_read"
-    "test_acl_templated_policy_wrote"
-    "test_agent_service_tagged_addresses"
-    "test_agent_service_connect"
-  ];
+  ]
+  ++ lib.concatAttrValues finalAttrs.passthru.optional-dependencies;
 
   pythonImportsCheck = [ "consul" ];
 
@@ -123,4 +60,4 @@ buildPythonPackage rec {
       panicgh
     ];
   };
-}
+})
diff --git a/pkgs/development/python-modules/consul/disable-docker-tests.patch b/pkgs/development/python-modules/consul/disable-docker-tests.patch
index a837a3c64c63..2ad59462fb89 100644
--- a/pkgs/development/python-modules/consul/disable-docker-tests.patch
+++ b/pkgs/development/python-modules/consul/disable-docker-tests.patch
@@ -1,8 +1,8 @@
 diff --git a/conftest.py b/conftest.py
-index 533d99c..c57afd8 100644
+index b9fb4b2..f38cb97 100644
 --- a/conftest.py
 +++ b/conftest.py
-@@ -7,11 +7,11 @@ import socket
+@@ -6,10 +6,10 @@ import os
  import time
  import uuid
  
@@ -16,4 +16,17 @@ index 533d99c..c57afd8 100644
 +#from docker.errors import APIError, NotFound
  from requests import RequestException
  
- CONSUL_VERSIONS = ["1.17.3", "1.19.2", "1.20.2"]
+@@ -159,11 +159,13 @@ def setup_and_teardown_consul(request, version, acl_master_token: str | None = N
+ 
+ @pytest.fixture(params=CONSUL_VERSIONS)
+ def consul_instance(request):
++    pytest.skip("Skip test requiring to run a Docker container")
+     yield from setup_and_teardown_consul(request, version=request.param)
+ 
+ 
+ @pytest.fixture(params=CONSUL_VERSIONS)
+ def acl_consul_instance(request):
++    pytest.skip("Skip test requiring to run a Docker container")
+     acl_master_token = uuid.uuid4().hex
+     yield from setup_and_teardown_consul(request, version=request.param, acl_master_token=acl_master_token)
+ 
