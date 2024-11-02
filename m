From: "Noa Aarts" <noa@voorwaarts.nl>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] google-cloud-iot: fix derivation
Date: Sat, 02 Nov 2024 14:26:56 +0000
Message-ID: <353138.patch.7cead3b24f24@nixpkgs.nixlore.dev>
In-Reply-To: <353138@nixpkgs.nixlore.dev>
References: <353138@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/353138/commits/7cead3b24f2412ecc81938c6aac55ff75081a6f8
X-GitHub-Login: itepastra
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Replaced the old `including_default_value_fields` with
`always_print_fields_with_no_presence` to make the tests pass
---
 .../python-modules/google-cloud-iot/default.nix          | 9 +++++++++
 1 file changed, 9 insertions(+)

diff --git a/pkgs/development/python-modules/google-cloud-iot/default.nix b/pkgs/development/python-modules/google-cloud-iot/default.nix
index 4cd4dc257fda..73ece34efc16 100644
--- a/pkgs/development/python-modules/google-cloud-iot/default.nix
+++ b/pkgs/development/python-modules/google-cloud-iot/default.nix
@@ -39,6 +39,15 @@ buildPythonPackage rec {
     pytestCheckHook
   ];
 
+  # including_default_value_fields was deprecated, the new version is called
+  # always_print_fields_with_no_presence
+  postPatch = ''
+    substituteInPlace "tests/unit/gapic/iot_v1/test_device_manager.py" \
+      --replace-fail "including_default_value_fields" "always_print_fields_with_no_presence"
+    substituteInPlace "google/cloud/iot_v1/services/device_manager/transports/rest.py" \
+      --replace-fail "including_default_value_fields" "always_print_fields_with_no_presence"
+  '';
+
   disabledTests = [
     # requires credentials
     "test_list_device_registries"
