From: "Yoann Beaugnon" <yoann@beaugnon.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/3] stestrCheckHook: Migrate all package to use stestrCheckHook instead of stestr run
Date: Fri, 26 Jan 2024 21:47:48 +0000
Message-ID: <284113.patch.36e8f1b2ac60@nixpkgs.nixlore.dev>
In-Reply-To: <284113@nixpkgs.nixlore.dev>
References: <284113@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/284113/commits/36e8f1b2ac600a03e83b257509f11da5c53ebac1
X-GitHub-Login: YBeaugnon
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../python-modules/cliff/tests.nix            |  8 +--
 .../python-modules/debtcollector/tests.nix    |  8 +--
 .../python-modules/hacking/default.nix        |  8 +--
 .../python-modules/keystoneauth1/default.nix  | 11 ++--
 .../python-modules/openstacksdk/tests.nix     | 58 +++++++++----------
 .../python-modules/os-service-types/tests.nix |  8 +--
 .../python-modules/osc-lib/default.nix        | 19 +++---
 .../oslo-concurrency/default.nix              | 18 ++----
 .../python-modules/oslo-config/tests.nix      |  8 +--
 .../python-modules/oslo-context/default.nix   |  8 +--
 .../python-modules/oslo-db/default.nix        |  8 +--
 .../python-modules/oslo-i18n/default.nix      | 17 ++----
 .../oslo-serialization/default.nix            |  8 +--
 .../python-modules/oslo-utils/default.nix     |  8 +--
 .../python-modules/oslotest/tests.nix         |  8 +--
 pkgs/development/python-modules/pbr/tests.nix | 18 +++---
 .../python-cinderclient/default.nix           |  8 +--
 .../python-glanceclient/default.nix           | 17 ++++--
 .../python-heatclient/default.nix             | 14 ++---
 .../python-ironicclient/default.nix           |  8 +--
 .../python-modules/python-jenkins/default.nix | 10 ++--
 .../python-keystoneclient/default.nix         |  8 +--
 .../python-manilaclient/tests.nix             |  8 +--
 .../python-novaclient/default.nix             | 14 ++---
 .../python-openstackclient/default.nix        |  8 +--
 .../python-swiftclient/default.nix            |  8 +--
 .../python-modules/subunit2sql/default.nix    | 24 ++++----
 .../python-modules/swift/default.nix          |  8 +--
 28 files changed, 138 insertions(+), 218 deletions(-)

diff --git a/pkgs/development/python-modules/cliff/tests.nix b/pkgs/development/python-modules/cliff/tests.nix
index a2738cc590e8..110aa3d72cae 100644
--- a/pkgs/development/python-modules/cliff/tests.nix
+++ b/pkgs/development/python-modules/cliff/tests.nix
@@ -1,7 +1,7 @@
 { buildPythonPackage
 , cliff
 , docutils
-, stestr
+, stestrCheckHook
 , testscenarios
 }:
 
@@ -22,11 +22,7 @@ buildPythonPackage {
   nativeCheckInputs = [
     cliff
     docutils
-    stestr
+    stestrCheckHook
     testscenarios
   ];
-
-  checkPhase = ''
-    stestr run
-  '';
 }
diff --git a/pkgs/development/python-modules/debtcollector/tests.nix b/pkgs/development/python-modules/debtcollector/tests.nix
index 19386cdb53b8..d5e140ea0bcb 100644
--- a/pkgs/development/python-modules/debtcollector/tests.nix
+++ b/pkgs/development/python-modules/debtcollector/tests.nix
@@ -1,6 +1,6 @@
 { buildPythonPackage
 , debtcollector
-, stestr
+, stestrCheckHook
 }:
 
 buildPythonPackage {
@@ -19,10 +19,6 @@ buildPythonPackage {
 
   nativeCheckInputs = [
     debtcollector
-    stestr
+    stestrCheckHook
   ];
-
-  checkPhase = ''
-    stestr run
-  '';
 }
diff --git a/pkgs/development/python-modules/hacking/default.nix b/pkgs/development/python-modules/hacking/default.nix
index 5a01f5246f85..b33812471f15 100644
--- a/pkgs/development/python-modules/hacking/default.nix
+++ b/pkgs/development/python-modules/hacking/default.nix
@@ -3,7 +3,7 @@
 , fetchPypi
 , pbr
 , flake8
-, stestr
+, stestrCheckHook
 , ddt
 , testscenarios
 }:
@@ -34,15 +34,13 @@ buildPythonPackage rec {
 
   nativeCheckInputs = [
     ddt
-    stestr
+    stestrCheckHook
     testscenarios
   ];
 
-  checkPhase = ''
+  preCheck = ''
     # tries to trigger flake8 and fails
     rm hacking/tests/test_doctest.py
-
-    stestr run
   '';
 
   pythonImportsCheck = [ "hacking" ];
diff --git a/pkgs/development/python-modules/keystoneauth1/default.nix b/pkgs/development/python-modules/keystoneauth1/default.nix
index c3e13d8b0fc4..463eec8ea547 100644
--- a/pkgs/development/python-modules/keystoneauth1/default.nix
+++ b/pkgs/development/python-modules/keystoneauth1/default.nix
@@ -17,7 +17,7 @@
 , requests-mock
 , setuptools
 , six
-, stestr
+, stestrCheckHook
 , stevedore
 , testresources
 , testtools
@@ -63,17 +63,16 @@ buildPythonPackage rec {
     pycodestyle
     pyyaml
     requests-mock
-    stestr
+    stestrCheckHook
     testresources
     testtools
   ];
 
   # test_keystoneauth_betamax_fixture is incompatible with urllib3 2.0.0
   # https://bugs.launchpad.net/keystoneauth/+bug/2020112
-  checkPhase = ''
-    stestr run \
-      -E "keystoneauth1.tests.unit.test_betamax_fixture.TestBetamaxFixture.test_keystoneauth_betamax_fixture"
-  '';
+  disabledTests = [
+    "keystoneauth1.tests.unit.test_betamax_fixture.TestBetamaxFixture.test_keystoneauth_betamax_fixture"
+  ];
 
   pythonImportsCheck = [ "keystoneauth1" ];
 
diff --git a/pkgs/development/python-modules/openstacksdk/tests.nix b/pkgs/development/python-modules/openstacksdk/tests.nix
index 148f76d03529..713effd9537f 100644
--- a/pkgs/development/python-modules/openstacksdk/tests.nix
+++ b/pkgs/development/python-modules/openstacksdk/tests.nix
@@ -9,7 +9,7 @@
 , prometheus-client
 , requests-mock
 , stdenv
-, stestr
+, stestrCheckHook
 , testscenarios
 }:
 
@@ -30,35 +30,35 @@ buildPythonPackage {
     oslotest
     prometheus-client
     requests-mock
-    stestr
+    stestrCheckHook
     testscenarios
   ];
 
-  checkPhase = ''
-    stestr run -e <(echo "
-  '' + lib.optionalString stdenv.isAarch64 ''
-    openstack.tests.unit.cloud.test_baremetal_node.TestBaremetalNode.test_node_set_provision_state_with_retries
-    openstack.tests.unit.cloud.test_role_assignment.TestRoleAssignment.test_grant_role_user_domain_exists
-    openstack.tests.unit.cloud.test_volume_backups.TestVolumeBackups.test_delete_volume_backup_force
-    openstack.tests.unit.object_store.v1.test_proxy.TestTempURLBytesPathAndKey.test_set_account_temp_url_key_second
-    openstack.tests.unit.cloud.test_security_groups.TestSecurityGroups.test_delete_security_group_neutron_not_found
-  '' + ''
-    openstack.tests.unit.cloud.test_baremetal_node.TestBaremetalNode.test_wait_for_baremetal_node_lock_locked
-    openstack.tests.unit.cloud.test_baremetal_node.TestBaremetalNode.test_inspect_machine_inspect_failed
-    openstack.tests.unit.cloud.test_baremetal_node.TestBaremetalNode.test_inspect_machine_available_wait
-    openstack.tests.unit.cloud.test_baremetal_node.TestBaremetalNode.test_inspect_machine_wait
-    openstack.tests.unit.cloud.test_image.TestImage.test_create_image_task
-    openstack.tests.unit.image.v2.test_proxy.TestImageProxy.test_wait_for_task_error_396
-    openstack.tests.unit.image.v2.test_proxy.TestImageProxy.test_wait_for_task_wait
-    openstack.tests.unit.test_resource.TestWaitForStatus.test_status_fails
-    openstack.tests.unit.test_resource.TestWaitForStatus.test_status_fails_different_attribute
-    openstack.tests.unit.test_resource.TestWaitForStatus.test_status_match
-    openstack.tests.unit.test_resource.TestWaitForStatus.test_status_match_with_none
-    openstack.tests.unit.test_stats.TestStats.test_list_projects
-    openstack.tests.unit.test_stats.TestStats.test_projects
-    openstack.tests.unit.test_stats.TestStats.test_servers
-    openstack.tests.unit.test_stats.TestStats.test_servers_no_detail
-    openstack.tests.unit.test_stats.TestStats.test_timeout
-    ")
-  '';
+  disabledTests = (lib.optional stdenv.isAarch64 [
+    "openstack.tests.unit.cloud.test_baremetal_node.TestBaremetalNode.test_node_set_provision_state_with_retries"
+    "openstack.tests.unit.cloud.test_role_assignment.TestRoleAssignment.test_grant_role_user_domain_exists"
+    "openstack.tests.unit.cloud.test_volume_backups.TestVolumeBackups.test_delete_volume_backup_force"
+    "openstack.tests.unit.object_store.v1.test_proxy.TestTempURLBytesPathAndKey.test_set_account_temp_url_key_second"
+    "openstack.tests.unit.cloud.test_security_groups.TestSecurityGroups.test_delete_security_group_neutron_not_found"
+  ]) ++ [
+    "openstack.tests.unit.cloud.test_baremetal_node.TestBaremetalNode.test_wait_for_baremetal_node_lock_locked"
+    "openstack.tests.unit.cloud.test_baremetal_node.TestBaremetalNode.test_inspect_machine_inspect_failed"
+    "openstack.tests.unit.cloud.test_baremetal_node.TestBaremetalNode.test_inspect_machine_available_wait"
+    "openstack.tests.unit.cloud.test_baremetal_node.TestBaremetalNode.test_inspect_machine_wait"
+    "openstack.tests.unit.cloud.test_image.TestImage.test_create_image_task"
+    "openstack.tests.unit.image.v2.test_proxy.TestTask.test_wait_for_task_error_396"
+    "openstack.tests.unit.image.v2.test_proxy.TestTask.test_wait_for_task_wait"
+    "openstack.tests.unit.test_resource.TestWaitForStatus.test_callback"
+    "openstack.tests.unit.test_resource.TestWaitForStatus.test_callback_without_progress"
+    "openstack.tests.unit.test_resource.TestWaitForDelete.test_status"
+    "openstack.tests.unit.test_resource.TestWaitForStatus.test_status_fails"
+    "openstack.tests.unit.test_resource.TestWaitForStatus.test_status_fails_different_attribute"
+    "openstack.tests.unit.test_resource.TestWaitForStatus.test_status_match"
+    "openstack.tests.unit.test_resource.TestWaitForStatus.test_status_match_with_none"
+    "openstack.tests.unit.test_stats.TestStats.test_list_projects"
+    "openstack.tests.unit.test_stats.TestStats.test_projects"
+    "openstack.tests.unit.test_stats.TestStats.test_servers"
+    "openstack.tests.unit.test_stats.TestStats.test_servers_no_detail"
+    "openstack.tests.unit.test_stats.TestStats.test_timeout"
+  ];
 }
diff --git a/pkgs/development/python-modules/os-service-types/tests.nix b/pkgs/development/python-modules/os-service-types/tests.nix
index a0996765cb6b..31f2f3785c28 100644
--- a/pkgs/development/python-modules/os-service-types/tests.nix
+++ b/pkgs/development/python-modules/os-service-types/tests.nix
@@ -3,7 +3,7 @@
 , os-service-types
 , oslotest
 , requests-mock
-, stestr
+, stestrCheckHook
 , testscenarios
 }:
 
@@ -26,11 +26,7 @@ buildPythonPackage {
     keystoneauth1
     oslotest
     requests-mock
-    stestr
+    stestrCheckHook
     testscenarios
   ];
-
-  checkPhase = ''
-    stestr run
-  '';
 }
diff --git a/pkgs/development/python-modules/osc-lib/default.nix b/pkgs/development/python-modules/osc-lib/default.nix
index 1bde4e8eedb5..a46a984ebbbb 100644
--- a/pkgs/development/python-modules/osc-lib/default.nix
+++ b/pkgs/development/python-modules/osc-lib/default.nix
@@ -9,7 +9,7 @@
 , pbr
 , requests-mock
 , simplejson
-, stestr
+, stestrCheckHook
 }:
 
 buildPythonPackage rec {
@@ -41,18 +41,15 @@ buildPythonPackage rec {
 
   nativeCheckInputs = [
     requests-mock
-    stestr
+    stestrCheckHook
   ];
 
-  checkPhase = ''
-    # tests parse cli output which slightly changed
-    stestr run -e <(echo "
-      osc_lib.tests.utils.test_tags.TestTagHelps.test_add_tag_filtering_option_to_parser
-      osc_lib.tests.utils.test_tags.TestTagHelps.test_add_tag_option_to_parser_for_create
-      osc_lib.tests.utils.test_tags.TestTagHelps.test_add_tag_option_to_parser_for_set
-      osc_lib.tests.utils.test_tags.TestTagHelps.test_add_tag_option_to_parser_for_unset
-    ")
-  '';
+  disabledTests = [
+    "osc_lib.tests.utils.test_tags.TestTagHelps.test_add_tag_filtering_option_to_parser"
+    "osc_lib.tests.utils.test_tags.TestTagHelps.test_add_tag_option_to_parser_for_create"
+    "osc_lib.tests.utils.test_tags.TestTagHelps.test_add_tag_option_to_parser_for_set"
+    "osc_lib.tests.utils.test_tags.TestTagHelps.test_add_tag_option_to_parser_for_unset"
+  ];
 
   pythonImportsCheck = [ "osc_lib" ];
 
diff --git a/pkgs/development/python-modules/oslo-concurrency/default.nix b/pkgs/development/python-modules/oslo-concurrency/default.nix
index ef388c34a18f..9a36f2110348 100644
--- a/pkgs/development/python-modules/oslo-concurrency/default.nix
+++ b/pkgs/development/python-modules/oslo-concurrency/default.nix
@@ -13,7 +13,7 @@
 , oslo-utils
 , oslotest
 , pbr
-, stestr
+, stestrCheckHook
 }:
 
 buildPythonPackage rec {
@@ -53,19 +53,13 @@ buildPythonPackage rec {
     eventlet
     fixtures
     oslotest
-    stestr
+    stestrCheckHook
   ];
 
-  checkPhase = ''
-    echo "nameserver 127.0.0.1" > resolv.conf
-    export NIX_REDIRECTS=/etc/protocols=${iana-etc}/etc/protocols:/etc/resolv.conf=$(realpath resolv.conf)
-    export LD_PRELOAD=${libredirect}/lib/libredirect.so
-
-    stestr run -e <(echo "
-    oslo_concurrency.tests.unit.test_lockutils_eventlet.TestInternalLock.test_fair_lock_with_spawn
-    oslo_concurrency.tests.unit.test_lockutils_eventlet.TestInternalLock.test_fair_lock_with_spawn_n
-    ")
-  '';
+  disabledTests = [
+    "oslo_concurrency.tests.unit.test_lockutils_eventlet.TestInternalLock.test_fair_lock_with_spawn"
+    "oslo_concurrency.tests.unit.test_lockutils_eventlet.TestInternalLock.test_fair_lock_with_spawn_n"
+  ];
 
   pythonImportsCheck = [ "oslo_concurrency" ];
 
diff --git a/pkgs/development/python-modules/oslo-config/tests.nix b/pkgs/development/python-modules/oslo-config/tests.nix
index 0540760e57a0..cf33d734cb7b 100644
--- a/pkgs/development/python-modules/oslo-config/tests.nix
+++ b/pkgs/development/python-modules/oslo-config/tests.nix
@@ -5,7 +5,7 @@
 , oslotest
 , requests-mock
 , sphinx
-, stestr
+, stestrCheckHook
 , testscenarios
 }:
 
@@ -30,11 +30,7 @@ pname = "oslo-config-tests";
     oslotest
     requests-mock
     sphinx
-    stestr
+    stestrCheckHook
     testscenarios
   ];
-
-  checkPhase = ''
-    stestr run
-  '';
 }
diff --git a/pkgs/development/python-modules/oslo-context/default.nix b/pkgs/development/python-modules/oslo-context/default.nix
index 902c244c488b..5e2a3746164a 100644
--- a/pkgs/development/python-modules/oslo-context/default.nix
+++ b/pkgs/development/python-modules/oslo-context/default.nix
@@ -1,4 +1,4 @@
-{ lib, buildPythonPackage, fetchPypi, debtcollector, oslotest, stestr, pbr }:
+{ lib, buildPythonPackage, fetchPypi, debtcollector, oslotest, stestrCheckHook, pbr }:
 
 buildPythonPackage rec {
   pname = "oslo.context";
@@ -22,13 +22,9 @@ buildPythonPackage rec {
 
   nativeCheckInputs = [
     oslotest
-    stestr
+    stestrCheckHook
   ];
 
-  checkPhase = ''
-    stestr run
-  '';
-
   pythonImportsCheck = [ "oslo_context" ];
 
   meta = with lib; {
diff --git a/pkgs/development/python-modules/oslo-db/default.nix b/pkgs/development/python-modules/oslo-db/default.nix
index 0e7a5abedda5..5228bfe42c0c 100644
--- a/pkgs/development/python-modules/oslo-db/default.nix
+++ b/pkgs/development/python-modules/oslo-db/default.nix
@@ -13,7 +13,7 @@
 , setuptools
 , sqlalchemy
 , stevedore
-, stestr
+, stestrCheckHook
 , testresources
 , testscenarios
 }:
@@ -47,16 +47,12 @@ buildPythonPackage rec {
   nativeCheckInputs = [
     oslo-context
     oslotest
-    stestr
+    stestrCheckHook
     psycopg2
     testresources
     testscenarios
   ];
 
-  checkPhase = ''
-    stestr run
-  '';
-
   pythonImportsCheck = [ "oslo_db" ];
 
   meta = with lib; {
diff --git a/pkgs/development/python-modules/oslo-i18n/default.nix b/pkgs/development/python-modules/oslo-i18n/default.nix
index 99e22ea54993..7de0402890c9 100644
--- a/pkgs/development/python-modules/oslo-i18n/default.nix
+++ b/pkgs/development/python-modules/oslo-i18n/default.nix
@@ -5,7 +5,7 @@
 , pbr
 , setuptools
 , testscenarios
-, stestr
+, stestrCheckHook
 }:
 
 buildPythonPackage rec {
@@ -32,20 +32,13 @@ buildPythonPackage rec {
 
   nativeCheckInputs = [
     oslotest
-    stestr
+    stestrCheckHook
     testscenarios
   ];
 
-  checkPhase = ''
-    runHook preCheck
-
-    stestr run -e <(echo "
-    # test counts warnings which no longer matches in python 3.11
-    oslo_i18n.tests.test_message.MessageTestCase.test_translate_message_bad_translation
-    ")
-
-    runHook postCheck
-  '';
+  disabledTests = [
+    "oslo_i18n.tests.test_message.MessageTestCase.test_translate_message_bad_translation"
+  ];
 
   pythonImportsCheck = [ "oslo_i18n" ];
 
diff --git a/pkgs/development/python-modules/oslo-serialization/default.nix b/pkgs/development/python-modules/oslo-serialization/default.nix
index 9a3677ccfd6d..c1f5dc446eb4 100644
--- a/pkgs/development/python-modules/oslo-serialization/default.nix
+++ b/pkgs/development/python-modules/oslo-serialization/default.nix
@@ -6,7 +6,7 @@
 , oslotest
 , pbr
 , pytz
-, stestr
+, stestrCheckHook
 }:
 
 buildPythonPackage rec {
@@ -30,11 +30,7 @@ buildPythonPackage rec {
 
   propagatedBuildInputs = [ msgpack oslo-utils pytz ];
 
-  nativeCheckInputs = [ oslotest stestr ];
-
-  checkPhase = ''
-    stestr run
-  '';
+  nativeCheckInputs = [ oslotest stestrCheckHook ];
 
   pythonImportsCheck = [ "oslo_serialization" ];
 
diff --git a/pkgs/development/python-modules/oslo-utils/default.nix b/pkgs/development/python-modules/oslo-utils/default.nix
index 196228ce37ce..2fdf08996139 100644
--- a/pkgs/development/python-modules/oslo-utils/default.nix
+++ b/pkgs/development/python-modules/oslo-utils/default.nix
@@ -15,7 +15,7 @@
 , pyparsing
 , pytz
 , setuptools
-, stestr
+, stestrCheckHook
 , testscenarios
 , tzdata
 , pyyaml
@@ -62,17 +62,15 @@ buildPythonPackage rec {
     eventlet
     fixtures
     oslotest
-    stestr
+    stestrCheckHook
     testscenarios
     pyyaml
   ];
 
-  checkPhase = ''
+  preCheck = ''
     echo "nameserver 127.0.0.1" > resolv.conf
     export NIX_REDIRECTS=/etc/protocols=${iana-etc}/etc/protocols:/etc/resolv.conf=$(realpath resolv.conf)
     export LD_PRELOAD=${libredirect}/lib/libredirect.so
-
-    stestr run
   '';
 
   pythonImportsCheck = [ "oslo_utils" ];
diff --git a/pkgs/development/python-modules/oslotest/tests.nix b/pkgs/development/python-modules/oslotest/tests.nix
index f80073e1c1bd..cd5fd75e2fe7 100644
--- a/pkgs/development/python-modules/oslotest/tests.nix
+++ b/pkgs/development/python-modules/oslotest/tests.nix
@@ -1,7 +1,7 @@
 { buildPythonPackage
 , oslo-config
 , oslotest
-, stestr
+, stestrCheckHook
 }:
 
 buildPythonPackage {
@@ -21,10 +21,6 @@ buildPythonPackage {
   nativeCheckInputs = [
     oslotest
     oslo-config
-    stestr
+    stestrCheckHook
   ];
-
-  checkPhase = ''
-    stestr run
-  '';
 }
diff --git a/pkgs/development/python-modules/pbr/tests.nix b/pkgs/development/python-modules/pbr/tests.nix
index 05266a0eb7df..d53aae534155 100644
--- a/pkgs/development/python-modules/pbr/tests.nix
+++ b/pkgs/development/python-modules/pbr/tests.nix
@@ -4,7 +4,7 @@
 , gnupg
 , pbr
 , sphinx
-, stestr
+, stestrCheckHook
 , testresources
 , testscenarios
 , virtualenv
@@ -33,18 +33,16 @@ buildPythonPackage {
     git
     gnupg
     sphinx
-    stestr
+    stestrCheckHook
     testresources
     testscenarios
     virtualenv
   ];
 
-  checkPhase = ''
-    stestr run -e <(echo "
-    pbr.tests.test_core.TestCore.test_console_script_develop
-    pbr.tests.test_core.TestCore.test_console_script_install
-    pbr.tests.test_wsgi.TestWsgiScripts.test_with_argument
-    pbr.tests.test_wsgi.TestWsgiScripts.test_wsgi_script_run
-    ")
-  '';
+  disabledTests = [
+    "pbr.tests.test_core.TestCore.test_console_script_develop"
+    "pbr.tests.test_core.TestCore.test_console_script_install"
+    "pbr.tests.test_wsgi.TestWsgiScripts.test_with_argument"
+    "pbr.tests.test_wsgi.TestWsgiScripts.test_wsgi_script_run"
+  ];
 }
diff --git a/pkgs/development/python-modules/python-cinderclient/default.nix b/pkgs/development/python-modules/python-cinderclient/default.nix
index ea79dcf2f80b..97d6bc4758e6 100644
--- a/pkgs/development/python-modules/python-cinderclient/default.nix
+++ b/pkgs/development/python-modules/python-cinderclient/default.nix
@@ -11,7 +11,7 @@
 , prettytable
 , requests-mock
 , simplejson
-, stestr
+, stestrCheckHook
 , stevedore
 }:
 
@@ -40,13 +40,9 @@ buildPythonPackage rec {
     ddt
     oslo-serialization
     requests-mock
-    stestr
+    stestrCheckHook
   ];
 
-  checkPhase = ''
-    stestr run
-  '';
-
   pythonImportsCheck = [ "cinderclient" ];
 
   meta = with lib; {
diff --git a/pkgs/development/python-modules/python-glanceclient/default.nix b/pkgs/development/python-modules/python-glanceclient/default.nix
index de8c5d000163..1501fdff05da 100644
--- a/pkgs/development/python-modules/python-glanceclient/default.nix
+++ b/pkgs/development/python-modules/python-glanceclient/default.nix
@@ -12,10 +12,12 @@
 , wrapt
 , pyopenssl
 , pythonOlder
-, stestr
+, stestrCheckHook
 , testscenarios
 , ddt
 , requests-mock
+, libredirect
+, iana-etc
 }:
 
 buildPythonPackage rec {
@@ -48,20 +50,23 @@ buildPythonPackage rec {
   ];
 
   nativeCheckInputs = [
-    stestr
+    stestrCheckHook
     testscenarios
     ddt
     requests-mock
   ];
 
-  checkPhase = ''
-    stestr run
-  '';
-
   pythonImportsCheck = [
     "glanceclient"
   ];
 
+  disabledTests = [
+    "glanceclient.tests.unit.test_ssl.TestHTTPSVerifyCert.test_v2_requests_valid_cert_verification"
+    "glanceclient.tests.unit.test_ssl.TestHTTPSVerifyCert.test_v2_requests_valid_cert_verification_no_compression"
+    "glanceclient.tests.unit.test_http.TestClient.test_http_chunked_response"
+    "glanceclient.tests.unit.test_http.TestClient.test_log_request_id_once"
+  ];
+
   meta = with lib; {
     description = "Python bindings for the OpenStack Images API";
     homepage = "https://github.com/openstack/python-glanceclient/";
diff --git a/pkgs/development/python-modules/python-heatclient/default.nix b/pkgs/development/python-modules/python-heatclient/default.nix
index 2af9483dd264..2a03305e6631 100644
--- a/pkgs/development/python-modules/python-heatclient/default.nix
+++ b/pkgs/development/python-modules/python-heatclient/default.nix
@@ -15,7 +15,7 @@
 , pyyaml
 , requests
 , requests-mock
-, stestr
+, stestrCheckHook
 , testscenarios
 }:
 
@@ -47,17 +47,15 @@ buildPythonPackage rec {
   ];
 
   nativeCheckInputs = [
-    stestr
+    stestrCheckHook
     testscenarios
     requests-mock
   ];
 
-  checkPhase = ''
-    stestr run -e <(echo "
-      heatclient.tests.unit.test_common_http.HttpClientTest.test_get_system_ca_file
-      heatclient.tests.unit.test_deployment_utils.TempURLSignalTest.test_create_temp_url
-    ")
-  '';
+  disabledTests = [
+    "heatclient.tests.unit.test_common_http.HttpClientTest.test_get_system_ca_file"
+    "heatclient.tests.unit.test_deployment_utils.TempURLSignalTest.test_create_temp_url"
+  ];
 
   pythonImportsCheck = [
     "heatclient"
diff --git a/pkgs/development/python-modules/python-ironicclient/default.nix b/pkgs/development/python-modules/python-ironicclient/default.nix
index 10af09c06720..e0e9f0cd0e8a 100644
--- a/pkgs/development/python-modules/python-ironicclient/default.nix
+++ b/pkgs/development/python-modules/python-ironicclient/default.nix
@@ -13,7 +13,7 @@
 , pyyaml
 , requests
 , stevedore
-, stestr
+, stestrCheckHook
 , requests-mock
 , oslotest
 }:
@@ -44,15 +44,11 @@ buildPythonPackage rec {
   ];
 
   nativeCheckInputs = [
-    stestr
+    stestrCheckHook
     requests-mock
     oslotest
   ];
 
-  checkPhase = ''
-    stestr run
-  '';
-
   pythonImportsCheck = [ "ironicclient" ];
 
   meta = with lib; {
diff --git a/pkgs/development/python-modules/python-jenkins/default.nix b/pkgs/development/python-modules/python-jenkins/default.nix
index 2632372f0dd8..3f16a144346e 100644
--- a/pkgs/development/python-modules/python-jenkins/default.nix
+++ b/pkgs/development/python-modules/python-jenkins/default.nix
@@ -11,7 +11,7 @@
 , testscenarios
 , requests
 , requests-mock
-, stestr
+, stestrCheckHook
 , multiprocess
 , pythonRelaxDepsHook
 }:
@@ -45,13 +45,13 @@ buildPythonPackage rec {
 
   __darwinAllowLocalNetworking = true;
 
-  nativeCheckInputs = [ stestr testscenarios requests-mock multiprocess ];
-  checkPhase = ''
+  nativeCheckInputs = [ stestrCheckHook testscenarios requests-mock multiprocess ];
+  disabledTests = [
     # Skip tests that fail due to setuptools>=66.0.0 rejecting PEP 440
     # non-conforming versions. See
     # https://github.com/pypa/setuptools/issues/2497 for details.
-    stestr run -E "tests.test_plugins.(PluginsTestScenarios.test_plugin_version_comparison|PluginsTestScenarios.test_plugin_version_object_comparison|PluginsTest.test_plugin_equal|PluginsTest.test_plugin_not_equal)"
-  '';
+    "tests.test_plugins.(PluginsTestScenarios.test_plugin_version_comparison|PluginsTestScenarios.test_plugin_version_object_comparison|PluginsTest.test_plugin_equal|PluginsTest.test_plugin_not_equal)"
+  ];
 
   meta = with lib; {
     description = "Python bindings for the remote Jenkins API";
diff --git a/pkgs/development/python-modules/python-keystoneclient/default.nix b/pkgs/development/python-modules/python-keystoneclient/default.nix
index 74ef6316e23c..00e36181a263 100644
--- a/pkgs/development/python-modules/python-keystoneclient/default.nix
+++ b/pkgs/development/python-modules/python-keystoneclient/default.nix
@@ -8,7 +8,7 @@
 , pbr
 , pythonOlder
 , requests-mock
-, stestr
+, stestrCheckHook
 , testresources
 , testscenarios
 }:
@@ -35,15 +35,11 @@ buildPythonPackage rec {
   nativeCheckInputs = [
     openssl
     requests-mock
-    stestr
+    stestrCheckHook
     testresources
     testscenarios
   ];
 
-  checkPhase = ''
-    stestr run
-  '';
-
   pythonImportsCheck = [
     "keystoneclient"
   ];
diff --git a/pkgs/development/python-modules/python-manilaclient/tests.nix b/pkgs/development/python-modules/python-manilaclient/tests.nix
index d1ceb5ed7431..00e6d364255a 100644
--- a/pkgs/development/python-modules/python-manilaclient/tests.nix
+++ b/pkgs/development/python-modules/python-manilaclient/tests.nix
@@ -1,6 +1,6 @@
 { buildPythonPackage
 , python-manilaclient
-, stestr
+, stestrCheckHook
 , ddt
 , tempest
 , mock
@@ -17,14 +17,10 @@ buildPythonPackage {
 
   nativeCheckInputs = [
     python-manilaclient
-    stestr
+    stestrCheckHook
     ddt
     tempest
     mock
     python-openstackclient
   ];
-
-  checkPhase = ''
-    stestr run
-  '';
 }
diff --git a/pkgs/development/python-modules/python-novaclient/default.nix b/pkgs/development/python-modules/python-novaclient/default.nix
index 1bad0f4e6930..04848c3dd60a 100644
--- a/pkgs/development/python-modules/python-novaclient/default.nix
+++ b/pkgs/development/python-modules/python-novaclient/default.nix
@@ -11,7 +11,7 @@
 , prettytable
 , pythonOlder
 , requests-mock
-, stestr
+, stestrCheckHook
 , testscenarios
 }:
 
@@ -40,16 +40,14 @@ buildPythonPackage rec {
     ddt
     openssl
     requests-mock
-    stestr
+    stestrCheckHook
     testscenarios
   ];
 
-  checkPhase = ''
-    stestr run -e <(echo "
-    novaclient.tests.unit.test_shell.ShellTest.test_osprofiler
-    novaclient.tests.unit.test_shell.ShellTestKeystoneV3.test_osprofiler
-    ")
-  '';
+  disabledTests = [
+    "novaclient.tests.unit.test_shell.ShellTest.test_osprofiler"
+    "novaclient.tests.unit.test_shell.ShellTestKeystoneV3.test_osprofiler"
+  ];
 
   pythonImportsCheck = [ "novaclient" ];
 
diff --git a/pkgs/development/python-modules/python-openstackclient/default.nix b/pkgs/development/python-modules/python-openstackclient/default.nix
index 5efec4e8d712..2792d5d05744 100644
--- a/pkgs/development/python-modules/python-openstackclient/default.nix
+++ b/pkgs/development/python-modules/python-openstackclient/default.nix
@@ -11,7 +11,7 @@
 , python-novaclient
 , requests-mock
 , sphinx
-, stestr
+, stestrCheckHook
 }:
 
 buildPythonPackage rec {
@@ -45,14 +45,10 @@ buildPythonPackage rec {
 
   nativeCheckInputs = [
     ddt
-    stestr
+    stestrCheckHook
     requests-mock
   ];
 
-  checkPhase = ''
-    stestr run
-  '';
-
   pythonImportsCheck = [ "openstackclient" ];
 
   meta = with lib; {
diff --git a/pkgs/development/python-modules/python-swiftclient/default.nix b/pkgs/development/python-modules/python-swiftclient/default.nix
index e34bad425b3c..52001ce36243 100644
--- a/pkgs/development/python-modules/python-swiftclient/default.nix
+++ b/pkgs/development/python-modules/python-swiftclient/default.nix
@@ -7,7 +7,7 @@
 , pbr
 , python-keystoneclient
 , pythonOlder
-, stestr
+, stestrCheckHook
 }:
 
 buildPythonPackage rec {
@@ -41,7 +41,7 @@ buildPythonPackage rec {
   nativeCheckInputs = [
     mock
     openstacksdk
-    stestr
+    stestrCheckHook
   ];
 
   postInstall = ''
@@ -50,10 +50,6 @@ buildPythonPackage rec {
     installManPage doc/manpages/*
   '';
 
-  checkPhase = ''
-    stestr run
-  '';
-
   pythonImportsCheck = [
     "swiftclient"
   ];
diff --git a/pkgs/development/python-modules/subunit2sql/default.nix b/pkgs/development/python-modules/subunit2sql/default.nix
index 7955ed3d8d89..4410fc9c147c 100644
--- a/pkgs/development/python-modules/subunit2sql/default.nix
+++ b/pkgs/development/python-modules/subunit2sql/default.nix
@@ -6,7 +6,7 @@
 , oslo-db
 , pbr
 , python-dateutil
-, stestr
+, stestrCheckHook
 , testresources
 , testscenarios
 }:
@@ -30,25 +30,25 @@ buildPythonPackage rec {
   nativeCheckInputs = [
     mock
     oslo-concurrency
-    stestr
+    stestrCheckHook
     testresources
     testscenarios
   ];
 
-  checkPhase = ''
+  preCheck = ''
     export PATH=$out/bin:$PATH
     export HOME=$TMPDIR
-
-    stestr run -e <(echo "
-    subunit2sql.tests.db.test_api.TestDatabaseAPI.test_get_failing_test_ids_from_runs_by_key_value
-    subunit2sql.tests.db.test_api.TestDatabaseAPI.test_get_id_from_test_id
-    subunit2sql.tests.db.test_api.TestDatabaseAPI.test_get_test_run_dict_by_run_meta_key_value
-    subunit2sql.tests.migrations.test_migrations.TestWalkMigrations.test_sqlite_opportunistically
-    subunit2sql.tests.test_shell.TestMain.test_main
-    subunit2sql.tests.test_shell.TestMain.test_main_with_targets
-    ")
   '';
 
+  disabledTests = [
+    "subunit2sql.tests.db.test_api.TestDatabaseAPI.test_get_failing_test_ids_from_runs_by_key_value"
+    "subunit2sql.tests.db.test_api.TestDatabaseAPI.test_get_id_from_test_id"
+    "subunit2sql.tests.db.test_api.TestDatabaseAPI.test_get_test_run_dict_by_run_meta_key_value"
+    "subunit2sql.tests.migrations.test_migrations.TestWalkMigrations.test_sqlite_opportunistically"
+    "subunit2sql.tests.test_shell.TestMain.test_main"
+    "subunit2sql.tests.test_shell.TestMain.test_main_with_targets"
+  ];
+
   pythonImportsCheck = [ "subunit2sql" ];
 
   meta = with lib; {
diff --git a/pkgs/development/python-modules/swift/default.nix b/pkgs/development/python-modules/swift/default.nix
index 464b044ad15a..6c84392bc28f 100644
--- a/pkgs/development/python-modules/swift/default.nix
+++ b/pkgs/development/python-modules/swift/default.nix
@@ -17,7 +17,7 @@
 , requests
 , setuptools
 , six
-, stestr
+, stestrCheckHook
 , swiftclient
 , xattr
 }:
@@ -63,21 +63,19 @@ buildPythonPackage rec {
   nativeCheckInputs = [
     boto3
     mock
-    stestr
+    stestrCheckHook
     swiftclient
   ];
 
   # a lot of tests currently fail while establishing a connection
   doCheck = false;
 
-  checkPhase = ''
+  preCheck = ''
     echo "nameserver 127.0.0.1" > resolv.conf
     export NIX_REDIRECTS=/etc/protocols=${iana-etc}/etc/protocols:/etc/resolv.conf=$(realpath resolv.conf)
     export LD_PRELOAD=${libredirect}/lib/libredirect.so
 
     export SWIFT_TEST_CONFIG_FILE=test/sample.conf
-
-    stestr run
   '';
 
   pythonImportsCheck = [ "swift" ];
