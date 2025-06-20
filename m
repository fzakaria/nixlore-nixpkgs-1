From: "Vai Srivastava" <vaisriv@icloud.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] python3Packages.signalrcore: init at 1.0.2
Date: Fri, 20 Jun 2025 02:26:40 +0000
Message-ID: <418309.patch.e797de124025@nixpkgs.nixlore.dev>
In-Reply-To: <418309@nixpkgs.nixlore.dev>
References: <418309@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/418309/commits/e797de1240251fca71d4cae2988bf5145d9baa24
X-GitHub-Login: vaisriv
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Co-authored-by: Sandro Jäckel <sandro.jaeckel@gmail.com>
Co-authored-by: dotlambda <github@dotlambda.de>
---
 .../python-modules/signalrcore/default.nix    | 72 +++++++++++++++++++
 pkgs/top-level/python-packages.nix            |  2 +
 2 files changed, 74 insertions(+)
 create mode 100644 pkgs/development/python-modules/signalrcore/default.nix

diff --git a/pkgs/development/python-modules/signalrcore/default.nix b/pkgs/development/python-modules/signalrcore/default.nix
new file mode 100644
index 000000000000..a9671c51c09e
--- /dev/null
+++ b/pkgs/development/python-modules/signalrcore/default.nix
@@ -0,0 +1,72 @@
+{
+  # lib & utils
+  lib,
+  buildPythonPackage,
+  fetchFromGitHub,
+  pytestCheckHook,
+
+  # build
+  setuptools,
+
+  # deps
+  msgpack,
+
+  # test deps
+  requests,
+}:
+
+buildPythonPackage rec {
+  pname = "signalrcore";
+  version = "1.0.2";
+  pyproject = true;
+
+  src = fetchFromGitHub {
+    owner = "mandrewcito";
+    repo = "signalrcore";
+    tag = version;
+    hash = "sha256-BLbD6IYo4YN1bvB33MIfHUVPEIm1DND5oh/k07e4odI=";
+  };
+
+  build-system = [ setuptools ];
+
+  dependencies = [ msgpack ];
+
+  nativeCheckInputs = [
+    pytestCheckHook
+    requests
+  ];
+
+  disabledTests = [
+    # requires network access
+    "test_check_azure_url"
+    "test_send"
+    "test_build"
+    "test_skip_negotiation"
+    "test_unsubscribe"
+    "test_enable_trace"
+    "test_enable_trace_messagepack"
+  ];
+
+  disabledTestPaths = [
+    # requires network access
+    "test/integration/builder/certificates_test.py"
+    "test/integration/connection_state_test.py"
+    "test/integration/open_close_test.py"
+    "test/integration/reconnection/*"
+    "test/integration/send/*"
+    "test/integration/streamming/*"
+    "test/integration/trace_test.py"
+    "test/integration/transport_test.py"
+  ];
+
+  pythonImportsCheck = [ "signalrcore" ];
+
+  meta = {
+    mainProgram = "signalrcore";
+    description = "Complete Python client for ASP.NET Core SignalR — supporting all transports, encodings, authentication, and reconnection strategies";
+    homepage = "https://mandrewcito.github.io/signalrcore";
+    changelog = "https://github.com/mandrewcito/signalrcore/releases/tag/${version}";
+    license = lib.licenses.mit;
+    maintainers = with lib.maintainers; [ vaisriv ];
+  };
+}
diff --git a/pkgs/top-level/python-packages.nix b/pkgs/top-level/python-packages.nix
index 71574797509c..6544b79e9ae9 100644
--- a/pkgs/top-level/python-packages.nix
+++ b/pkgs/top-level/python-packages.nix
@@ -17636,6 +17636,8 @@ self: super: with self; {
 
   sievelib = callPackage ../development/python-modules/sievelib { };
 
+  signalrcore = callPackage ../development/python-modules/signalrcore { };
+
   signalslot = callPackage ../development/python-modules/signalslot { };
 
   signedjson = callPackage ../development/python-modules/signedjson { };
