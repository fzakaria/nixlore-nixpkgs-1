From: "Yiyu Zhou" <yiyu@yiyuzhou.io>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/3] python3Packages.ha-mcp: disable busy port tests on darwin
Date: Fri, 11 Dec 2026 20:21:43 +0000
Message-ID: <601006.patch.be1ed4544517@nixpkgs.nixlore.dev>
In-Reply-To: <601006@nixpkgs.nixlore.dev>
References: <601006@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/601006/commits/be1ed45445171ed2249e2c160e6caf2c24fcbb05
X-GitHub-Login: yzhou216
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
Message-ID: <20261211202143.1YpYl4buzgKc-4b5zXU6P0X59iaW2QwItddWXy-UkhU@z>

---
 pkgs/development/python-modules/ha-mcp/default.nix | 7 +++++++
 1 file changed, 7 insertions(+)

diff --git a/pkgs/development/python-modules/ha-mcp/default.nix b/pkgs/development/python-modules/ha-mcp/default.nix
index 83e35abcda14..42f0cf5187b3 100644
--- a/pkgs/development/python-modules/ha-mcp/default.nix
+++ b/pkgs/development/python-modules/ha-mcp/default.nix
@@ -1,5 +1,6 @@
 {
   lib,
+  stdenv,
   buildPythonPackage,
   fetchFromGitHub,
   uv-build,
@@ -176,6 +177,12 @@ buildPythonPackage (finalAttrs: {
     "tests/src/unit/test_webhook_proxy_oauth_unified.py::test_dcr_register_rejects_deeply_nested_json"
     # error count is lightly different
     "tests/src/unit/test_bulk_device_control.py::TestRegisteredBulkToolCompatibility::test_mixed_schema_invalid_rows_are_reported_without_aborting"
+  ]
+  ++ lib.optionals stdenv.hostPlatform.isDarwin [
+    # binding a port that is already in use succeeds on darwin
+    "tests/src/unit/test_embedded_listen.py::test_busy_port_reads_as_a_startup_exit"
+    "tests/src/unit/test_listen_sockets.py::test_port_in_use_is_reported_not_skipped"
+    "tests/src/unit/test_listen_sockets.py::test_port_held_on_ipv6_only_keeps_the_ipv4_listener"
   ];
 
   passthru.updateScript = nix-update-script {
