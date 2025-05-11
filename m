From: "Sarah Clark" <seclark@nextquestion.net>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python3Packages.aioopenssl: disable failing network tests
Date: Sun, 11 May 2025 02:51:36 +0000
Message-ID: <406044.patch.333e91d1c39f@nixpkgs.nixlore.dev>
In-Reply-To: <406044@nixpkgs.nixlore.dev>
References: <406044@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/406044/commits/333e91d1c39f22da5007eb65185b0417009ca89d
X-GitHub-Login: sarahec
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../python-modules/aioopenssl/default.nix     | 39 +++++++++++++++++--
 1 file changed, 36 insertions(+), 3 deletions(-)

diff --git a/pkgs/development/python-modules/aioopenssl/default.nix b/pkgs/development/python-modules/aioopenssl/default.nix
index 1268a44732bb..b69ba513263f 100644
--- a/pkgs/development/python-modules/aioopenssl/default.nix
+++ b/pkgs/development/python-modules/aioopenssl/default.nix
@@ -1,16 +1,23 @@
 {
   lib,
+  stdenv,
   buildPythonPackage,
   fetchFromGitHub,
+
+  # build-system
+  setuptools,
+
+  # dependencies
   pyopenssl,
+
+  # test
   pytestCheckHook,
 }:
 
 buildPythonPackage rec {
   pname = "aioopenssl";
   version = "0.6.0";
-
-  format = "setuptools";
+  pyproject = true;
 
   src = fetchFromGitHub {
     owner = "horazont";
@@ -19,12 +26,38 @@ buildPythonPackage rec {
     hash = "sha256-7Q+4/DlP+kUnC3YNk7woJaxLEEiuVmolUOajepM003Q=";
   };
 
-  propagatedBuildInputs = [ pyopenssl ];
+  build-system = [ setuptools ];
+
+  dependencies = [ pyopenssl ];
 
   pythonImportsCheck = [ "aioopenssl" ];
 
   nativeCheckInputs = [ pytestCheckHook ];
 
+  # Tests that fail in when built in the Darwin sandbox.
+  disabledTests = lib.optionals stdenv.hostPlatform.isDarwin [
+    # address already in use
+    "test_renegotiate"
+    # permission error (tries to bind to port not allowed by sandbox)
+    "test_abort"
+    "test_close_during_handshake"
+    "test_connect_send_recv_close"
+    "test_data_is_sent_after_handshake"
+    "test_local_addr"
+    "test_no_data_is_received_after_handshake"
+    "test_no_data_is_received_if_handshake_crashes"
+    "test_no_data_is_sent_if_handshake_crashes"
+    "test_post_handshake_exception_is_propagated"
+    "test_recv_large_data"
+    "test_renegotiation"
+    "test_send_and_receive_data"
+    "test_send_large_data"
+    "test_send_recv_large_data"
+    "test_starttls"
+  ];
+
+  __darwinAlowLocalNetworking = true;
+
   meta = {
     description = "TLS-capable transport using OpenSSL for asyncio";
     homepage = "https://github.com/horazont/aioopenssl";
