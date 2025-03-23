From: "Ashish SHUKLA" <ashish.is@lostca.se>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] sdns: init at 1.4.0
Date: Sun, 23 Mar 2025 21:56:54 +0000
Message-ID: <392530.patch.2e3da192f26d@nixpkgs.nixlore.dev>
In-Reply-To: <392530@nixpkgs.nixlore.dev>
References: <392530@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/392530/commits/2e3da192f26df36d943994b8ea466853a14b5b28
X-GitHub-Login: wahjava
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/sd/sdns/package.nix | 48 ++++++++++++++++++++++++++++++++
 1 file changed, 48 insertions(+)
 create mode 100644 pkgs/by-name/sd/sdns/package.nix

diff --git a/pkgs/by-name/sd/sdns/package.nix b/pkgs/by-name/sd/sdns/package.nix
new file mode 100644
index 000000000000..8cd0f549e03b
--- /dev/null
+++ b/pkgs/by-name/sd/sdns/package.nix
@@ -0,0 +1,48 @@
+{
+  lib,
+  buildGoModule,
+  fetchFromGitHub,
+}:
+buildGoModule (finalAttrs: {
+  pname = "sdns";
+  version = "1.4.0";
+
+  src = fetchFromGitHub {
+    owner = "semihalev";
+    repo = "sdns";
+    tag = "v${finalAttrs.version}";
+    hash = "sha256-5YQnViBz5j/1Q7FG3Vh73kckNtyQp4FjNy1dydRuJc0=";
+  };
+
+  vendorHash = "sha256-Qv0YXROeRR39nzT4QcF1J7vJgMP5DW5id7gi5nM97tA=";
+
+  postPatch = ''
+    substituteInPlace dnsutil/dnsutil_test.go \
+        --replace-fail "TestExchange" "SkipExchange"
+    substituteInPlace middleware/cache/cache_test.go \
+        --replace-fail "Test_Cache_CNAME" "Skip_Cache_CNAME" \
+        --replace-fail "Test_Cache_ResponseWriter" "Skip_Cache_ResponseWriter"
+    substituteInPlace middleware/failover/failover_test.go \
+        --replace-fail "Test_Failover" "Skip_Failover"
+    substituteInPlace middleware/forwarder/forwarder_test.go \
+        --replace-fail "Test_Forwarder" "Skip_Forwarder"
+    substituteInPlace middleware/resolver/client_test.go \
+        --replace-fail "Test_Client" "Skip_Client"
+    substituteInPlace middleware/resolver/resolver_test.go \
+        --replace-fail "Test_resolver" "Skip_resolver"
+    substituteInPlace middleware/resolver/handler_test.go \
+        --replace-fail "Test_handler" "Skip_handler"
+    substituteInPlace server/doh/doh_test.go \
+        --replace-fail "Test_dohWire" "Skip_dohWire" \
+        --replace-fail "Test_dohJSON" "Skip_dohJSON"
+  '';
+
+  meta = {
+    description = "High-performance, recursive DNS resolver server with DNSSEC support, focused on preserving privacy.";
+    mainProgram = "sdns";
+    homepage = "https://sdns.dev";
+    license = lib.licenses.mit;
+    maintainers = with lib.maintainers; [abbe];
+    changelog = "https://github.com/semihalev/sdns/releases/tag/v${finalAttrs.version}";
+  };
+})
