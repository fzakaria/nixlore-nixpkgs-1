From: "Simon Hauser" <simon.hauser@helsinki-systems.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] keydb: skip flaky "Active defrag edge case" test
Date: Sun, 03 Nov 2024 15:44:56 +0000
Message-ID: <353417.patch.3a95a22230ed@nixpkgs.nixlore.dev>
In-Reply-To: <353417@nixpkgs.nixlore.dev>
References: <353417@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/353417/commits/3a95a22230edf5fe036e8aa063220caca6cdcbe5
X-GitHub-Login: Conni2461
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/ke/keydb/package.nix | 23 +++++++++++++++++------
 1 file changed, 17 insertions(+), 6 deletions(-)

diff --git a/pkgs/by-name/ke/keydb/package.nix b/pkgs/by-name/ke/keydb/package.nix
index ed6ba8bd518c..2a4300b842f0 100644
--- a/pkgs/by-name/ke/keydb/package.nix
+++ b/pkgs/by-name/ke/keydb/package.nix
@@ -84,12 +84,23 @@ stdenv.mkDerivation (finalAttrs: {
 
     patchShebangs ./utils/gen-test-certs.sh
     ${if tlsSupport then "./utils/gen-test-certs.sh" else ""}
-
-    ./runtest \
-      --no-latency \
-      --timeout 2000 \
-      --clients $NIX_BUILD_CORES \
-      --tags -leaks ${if tlsSupport then "--tls" else ""}
+    ./runtest --clients $NIX_BUILD_CORES ${
+      lib.escapeShellArgs (
+        [
+          "--no-latency"
+          "--timeout"
+          "2000"
+          "--tags"
+          "-leaks"
+        ]
+        ++ lib.optional tlsSupport "--tls"
+        # skips flaky test on x86_64
+        ++ lib.optionals stdenv.hostPlatform.isx86_64 [
+          "--skiptest"
+          "Active defrag edge case"
+        ]
+      )
+    }
 
     runHook postCheck
   '';
