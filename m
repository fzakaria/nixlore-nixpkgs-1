From: "Rintaro Okamura" <rintaro.okamura@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/4] open-policy-agent: add skipped tests for darwin
Date: Wed, 09 Jul 2025 10:53:19 +0000
Message-ID: <423747.patch.c00835a6f90a@nixpkgs.nixlore.dev>
In-Reply-To: <423747@nixpkgs.nixlore.dev>
References: <423747@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/423747/commits/c00835a6f90a18f1c3b67094b7bca8e0f9d797b1
X-GitHub-Login: rinx
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Signed-off-by: Rintaro Okamura <rintaro.okamura@gmail.com>
---
 pkgs/by-name/op/open-policy-agent/package.nix | 3 +++
 1 file changed, 3 insertions(+)

diff --git a/pkgs/by-name/op/open-policy-agent/package.nix b/pkgs/by-name/op/open-policy-agent/package.nix
index 8208d1b4486a..2766b257a23d 100644
--- a/pkgs/by-name/op/open-policy-agent/package.nix
+++ b/pkgs/by-name/op/open-policy-agent/package.nix
@@ -61,6 +61,9 @@ buildGoModule (finalAttrs: {
         # Skip tests that require network, not available in the darwin sandbox
         "TestHTTPSClient"
         "TestHTTPSNoClientCerts"
+        "TestSocketHTTPGetRequest"
+
+        "TestBenchMainWithBundleRegoVersion"
       ]
       ++ lib.optionals (!enableWasmEval) [
         "TestRegoTargetWasmAndTargetPluginDisablesIndexingTopdownStages"
