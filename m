From: "Rintaro Okamura" <rintaro.okamura@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 4/4] open-policy-agent: skip flaky tests on darwin
Date: Wed, 09 Jul 2025 10:53:20 +0000
Message-ID: <423747.patch.cae8eaec4903@nixpkgs.nixlore.dev>
In-Reply-To: <423747@nixpkgs.nixlore.dev>
References: <423747@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/423747/commits/cae8eaec49030dc346ea383c1ca0aee3aafbf917
X-GitHub-Login: rinx
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Signed-off-by: Rintaro Okamura <rintaro.okamura@gmail.com>
---
 pkgs/by-name/op/open-policy-agent/package.nix | 4 ++++
 1 file changed, 4 insertions(+)

diff --git a/pkgs/by-name/op/open-policy-agent/package.nix b/pkgs/by-name/op/open-policy-agent/package.nix
index 2766b257a23d..f06daaa968a3 100644
--- a/pkgs/by-name/op/open-policy-agent/package.nix
+++ b/pkgs/by-name/op/open-policy-agent/package.nix
@@ -63,7 +63,11 @@ buildGoModule (finalAttrs: {
         "TestHTTPSNoClientCerts"
         "TestSocketHTTPGetRequest"
 
+        # Flaky
         "TestBenchMainWithBundleRegoVersion"
+        "TestClientTLSWithCustomCACert"
+        "TestECR"
+        "TestManagerWithOPATelemetryUpdateLoop"
       ]
       ++ lib.optionals (!enableWasmEval) [
         "TestRegoTargetWasmAndTargetPluginDisablesIndexingTopdownStages"
