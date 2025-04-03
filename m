From: "Wroclaw" <wroclaw223@outlook.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 29/33] python3Packages.semgrep: don't use pythonPackages for dependencies
Date: Thu, 03 Apr 2025 15:25:13 +0000
Message-ID: <395785.patch.e6c6acdd0733@nixpkgs.nixlore.dev>
In-Reply-To: <395785@nixpkgs.nixlore.dev>
References: <395785@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/395785/commits/e6c6acdd073376ae9e1fc6dd9b16f3a7323f7acc
X-GitHub-Login: amozeo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../python-modules/semgrep/default.nix        | 53 ++++++++++---------
 1 file changed, 27 insertions(+), 26 deletions(-)

diff --git a/pkgs/development/python-modules/semgrep/default.nix b/pkgs/development/python-modules/semgrep/default.nix
index 52b9d08a56bf..91abd5bea075 100644
--- a/pkgs/development/python-modules/semgrep/default.nix
+++ b/pkgs/development/python-modules/semgrep/default.nix
@@ -4,7 +4,6 @@
   fetchFromGitHub,
   semgrep-core,
   buildPythonPackage,
-  pythonPackages,
 
   pytestCheckHook,
   git,
@@ -12,27 +11,32 @@
   # python packages
   attrs,
   boltons,
-  colorama,
   click,
   click-option-group,
+  colorama,
+  defusedxml,
+  flaky,
   glom,
+  jsonschema,
+  opentelemetry-api,
+  opentelemetry-exporter-otlp-proto-http,
+  opentelemetry-instrumentation-requests,
+  opentelemetry-sdk,
+  packaging,
+  peewee,
+  pytest-freezegun,
+  pytest-mock,
+  pytest-snapshot,
+  python-lsp-jsonrpc,
   requests,
   rich,
   ruamel-yaml,
+  tomli,
   tqdm,
-  packaging,
-  jsonschema,
-  wcmatch,
-  peewee,
-  defusedxml,
-  urllib3,
+  types-freezegun,
   typing-extensions,
-  python-lsp-jsonrpc,
-  tomli,
-  opentelemetry-api,
-  opentelemetry-sdk,
-  opentelemetry-exporter-otlp-proto-http,
-  opentelemetry-instrumentation-requests,
+  urllib3,
+  wcmatch,
 }:
 
 # testing locally post build:
@@ -106,18 +110,15 @@ buildPythonPackage rec {
 
   doCheck = true;
 
-  nativeCheckInputs =
-    [
-      git
-      pytestCheckHook
-    ]
-    ++ (with pythonPackages; [
-      flaky
-      pytest-snapshot
-      pytest-mock
-      pytest-freezegun
-      types-freezegun
-    ]);
+  nativeCheckInputs = [
+    git
+    pytestCheckHook
+    flaky
+    pytest-snapshot
+    pytest-mock
+    pytest-freezegun
+    types-freezegun
+  ];
 
   disabledTestPaths = [
     "tests/default/e2e"
