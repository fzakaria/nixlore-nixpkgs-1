From: "Pol Dellaiera" <pol.dellaiera@protonmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] python312Packages.opentelemetry-instrumentation-httpx: init at 0.50b0
Date: Tue, 01 Apr 2025 06:45:17 +0000
Message-ID: <395086.patch.c7354f14f3e4@nixpkgs.nixlore.dev>
In-Reply-To: <395086@nixpkgs.nixlore.dev>
References: <395086@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/395086/commits/c7354f14f3e4c1ffb5a8e775e6a45010a3f57b94
X-GitHub-Login: drupol
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../default.nix                               | 41 +++++++++++++++++++
 pkgs/top-level/python-packages.nix            |  4 ++
 2 files changed, 45 insertions(+)
 create mode 100644 pkgs/development/python-modules/opentelemetry-instrumentation-httpx/default.nix

diff --git a/pkgs/development/python-modules/opentelemetry-instrumentation-httpx/default.nix b/pkgs/development/python-modules/opentelemetry-instrumentation-httpx/default.nix
new file mode 100644
index 000000000000..4fe687d399dd
--- /dev/null
+++ b/pkgs/development/python-modules/opentelemetry-instrumentation-httpx/default.nix
@@ -0,0 +1,41 @@
+{
+  buildPythonPackage,
+  hatchling,
+  httpx,
+  opentelemetry-api,
+  opentelemetry-instrumentation,
+  opentelemetry-util-http,
+  opentelemetry-test-utils,
+  pytestCheckHook,
+  respx,
+}:
+
+buildPythonPackage {
+  inherit (opentelemetry-instrumentation) version src;
+  pname = "opentelemetry-instrumentation-httpx";
+  pyproject = true;
+
+  sourceRoot = "${opentelemetry-instrumentation.src.name}/instrumentation/opentelemetry-instrumentation-httpx";
+
+  build-system = [ hatchling ];
+
+  dependencies = [
+    httpx
+    opentelemetry-api
+    opentelemetry-instrumentation
+    opentelemetry-util-http
+  ];
+
+  nativeCheckInputs = [
+    opentelemetry-test-utils
+    pytestCheckHook
+    respx
+  ];
+
+  pythonImportsCheck = [ "opentelemetry.instrumentation.httpx" ];
+
+  meta = opentelemetry-instrumentation.meta // {
+    homepage = "https://github.com/open-telemetry/opentelemetry-python-contrib/blob/main/instrumentation/opentelemetry-instrumentation-httpx";
+    description = "Allows tracing HTTP requests made by the httpx library";
+  };
+}
diff --git a/pkgs/top-level/python-packages.nix b/pkgs/top-level/python-packages.nix
index 3ef9e19f4662..d105ed810492 100644
--- a/pkgs/top-level/python-packages.nix
+++ b/pkgs/top-level/python-packages.nix
@@ -10291,6 +10291,10 @@ self: super: with self; {
     callPackage ../development/python-modules/opentelemetry-instrumentation-grpc
       { };
 
+  opentelemetry-instrumentation-httpx =
+    callPackage ../development/python-modules/opentelemetry-instrumentation-httpx
+      { };
+
   opentelemetry-instrumentation-logging =
     callPackage ../development/python-modules/opentelemetry-instrumentation-logging
       { };
