From: "Andrew Kvalheim" <andrew@kvalhe.im>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] parsedmarc: move dependency override from application to module
Date: Sat, 24 Aug 2024 19:51:43 +0000
Message-ID: <337081.patch.77fc1ed98d56@nixpkgs.nixlore.dev>
In-Reply-To: <337081@nixpkgs.nixlore.dev>
References: <337081@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/337081/commits/77fc1ed98d56e33b7cf57e765f103a801f9dd38a
X-GitHub-Login: AndrewKvalheim
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

python3Packages.parsedmarc was broken by updating msgraph-core from
major version 0 to 1 in #294305. A workaround was subsequently applied
to the parsedmarc application in #280940 but the module remained broken.
---
 pkgs/by-name/pa/parsedmarc/package.nix        | 44 +------------------
 .../python-modules/parsedmarc/default.nix     | 25 +++++++++--
 2 files changed, 24 insertions(+), 45 deletions(-)

diff --git a/pkgs/by-name/pa/parsedmarc/package.nix b/pkgs/by-name/pa/parsedmarc/package.nix
index f6b38bf7d3c3..8865a06acb79 100644
--- a/pkgs/by-name/pa/parsedmarc/package.nix
+++ b/pkgs/by-name/pa/parsedmarc/package.nix
@@ -1,44 +1,4 @@
-{
-  python3,
-  fetchFromGitHub,
-}:
+{ python3Packages }:
 
-let
-  python = python3.override {
-    self = python;
-    packageOverrides = self: super: {
-      # https://github.com/domainaware/parsedmarc/issues/464
-      msgraph-core = super.msgraph-core.overridePythonAttrs (old: rec {
-        version = "0.2.2";
-
-        src = fetchFromGitHub {
-          owner = "microsoftgraph";
-          repo = "msgraph-sdk-python-core";
-          rev = "v${version}";
-          hash = "sha256-eRRlG3GJX3WeKTNJVWgNTTHY56qiUGOlxtvEZ2xObLA=";
-        };
-
-        nativeBuildInputs = with self; [
-          flit-core
-        ];
-
-        propagatedBuildInputs = with self; [
-          requests
-        ];
-
-        nativeCheckInputs = with self; [
-          pytestCheckHook
-          responses
-        ];
-
-        disabledTestPaths = [
-          "tests/integration"
-        ];
-
-        pythonImportsCheck = [ "msgraph.core" ];
-      });
-    };
-  };
-in
-with python.pkgs;
+with python3Packages;
 toPythonApplication parsedmarc
diff --git a/pkgs/development/python-modules/parsedmarc/default.nix b/pkgs/development/python-modules/parsedmarc/default.nix
index 3a9252f15d06..ff41241c7f50 100644
--- a/pkgs/development/python-modules/parsedmarc/default.nix
+++ b/pkgs/development/python-modules/parsedmarc/default.nix
@@ -17,6 +17,7 @@
   elasticsearch-dsl,
   elasticsearch,
   expiringdict,
+  flit-core,
   geoip2,
   google-api-core,
   google-api-python-client,
@@ -45,6 +46,26 @@ let
     url = "https://raw.githubusercontent.com/domainaware/parsedmarc/77331b55c54cb3269205295bd57d0ab680638964/grafana/Grafana-DMARC_Reports.json";
     sha256 = "0wbihyqbb4ndjg79qs8088zgrcg88km8khjhv2474y7nzjzkf43i";
   };
+
+  # https://github.com/domainaware/parsedmarc/issues/464
+  msgraph-core-0 = msgraph-core.overridePythonAttrs (old: rec {
+    version = "0.2.2";
+
+    src = old.src.override {
+      tag = "v${version}";
+      hash = "sha256-eRRlG3GJX3WeKTNJVWgNTTHY56qiUGOlxtvEZ2xObLA=";
+    };
+
+    nativeBuildInputs = [
+      flit-core
+    ];
+
+    disabledTestPaths = [
+      "tests/integration"
+    ];
+
+    pythonImportsCheck = [ "msgraph.core" ];
+  });
 in
 buildPythonPackage rec {
   pname = "parsedmarc";
@@ -87,7 +108,7 @@ buildPythonPackage rec {
     kafka-python-ng
     lxml
     mailsuite
-    msgraph-core
+    msgraph-core-0
     opensearch-py
     publicsuffixlist
     pygelf
@@ -114,7 +135,5 @@ buildPythonPackage rec {
     license = lib.licenses.asl20;
     maintainers = with lib.maintainers; [ talyz ];
     mainProgram = "parsedmarc";
-    # https://github.com/domainaware/parsedmarc/issues/464
-    broken = lib.versionAtLeast msgraph-core.version "1.0.0";
   };
 }
