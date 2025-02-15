From: "natsukium" <tomoya.otabi@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 4/5] python312Packages.opentelemetry-semantic-conventions-ai: init at 0.4.2
Date: Sat, 15 Feb 2025 13:20:00 +0000
Message-ID: <382307.patch.84793be76041@nixpkgs.nixlore.dev>
In-Reply-To: <382307@nixpkgs.nixlore.dev>
References: <382307@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/382307/commits/84793be760413929887da123111e2349ebea0140
X-GitHub-Login: natsukium
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../default.nix                               | 32 +++++++++++++++++++
 pkgs/top-level/python-packages.nix            |  2 ++
 2 files changed, 34 insertions(+)
 create mode 100644 pkgs/development/python-modules/opentelemetry-semantic-conventions-ai/default.nix

diff --git a/pkgs/development/python-modules/opentelemetry-semantic-conventions-ai/default.nix b/pkgs/development/python-modules/opentelemetry-semantic-conventions-ai/default.nix
new file mode 100644
index 000000000000..64927cda4c0c
--- /dev/null
+++ b/pkgs/development/python-modules/opentelemetry-semantic-conventions-ai/default.nix
@@ -0,0 +1,32 @@
+{
+  lib,
+  buildPythonPackage,
+  fetchPypi,
+  poetry-core,
+}:
+
+buildPythonPackage rec {
+  pname = "opentelemetry-semantic-conventions-ai";
+  version = "0.4.2";
+  pyproject = true;
+
+  src = fetchPypi {
+    pname = "opentelemetry_semantic_conventions_ai";
+    inherit version;
+    hash = "sha256-kLlpx9g44D4wqRUP/kZUPY5Y6dc3DHIh/TDUzk16G5Y=";
+  };
+
+  build-system = [ poetry-core ];
+
+  pythonImportsCheck = [ "opentelemetry.semconv_ai" ];
+
+  # no tests
+  doCheck = false;
+
+  meta = {
+    description = "OpenTelemetry Semantic Conventions Extension for Large Language Models";
+    homepage = "https://pypi.org/project/opentelemetry-semantic-conventions-ai";
+    license = lib.licenses.asl20;
+    maintainers = with lib.maintainers; [ natsukium ];
+  };
+}
diff --git a/pkgs/top-level/python-packages.nix b/pkgs/top-level/python-packages.nix
index 4e11a292a41c..7aa94feba827 100644
--- a/pkgs/top-level/python-packages.nix
+++ b/pkgs/top-level/python-packages.nix
@@ -9863,6 +9863,8 @@ self: super: with self; {
 
   opentelemetry-semantic-conventions = callPackage ../development/python-modules/opentelemetry-semantic-conventions { };
 
+  opentelemetry-semantic-conventions-ai = callPackage ../development/python-modules/opentelemetry-semantic-conventions-ai { };
+
   opentelemetry-sdk = callPackage ../development/python-modules/opentelemetry-sdk { };
 
   opentelemetry-test-utils = callPackage ../development/python-modules/opentelemetry-test-utils { };
