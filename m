From: "Martin Weinelt" <hexa@darmstadt.ccc.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 4/4] lego: run tests
Date: Fri, 11 Dec 2026 17:30:25 +0000
Message-ID: <600920.patch.20ee974c6d00@nixpkgs.nixlore.dev>
In-Reply-To: <600920@nixpkgs.nixlore.dev>
References: <600920@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/600920/commits/20ee974c6d00cf9913587b471576f9b265d796fe
X-GitHub-Login: mweinelt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/le/lego/package.nix | 55 ++++++++++++++++++++++++++++++--
 1 file changed, 53 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/le/lego/package.nix b/pkgs/by-name/le/lego/package.nix
index f99bb7ec99ef..55ee1d062fe1 100644
--- a/pkgs/by-name/le/lego/package.nix
+++ b/pkgs/by-name/le/lego/package.nix
@@ -16,9 +16,11 @@ buildGoModule (finalAttrs: {
     hash = "sha256-KL0eTYnDIbdA+z97mSt3Lo+EUbVDsn66yWQDXHuYYgk=";
   };
 
-  vendorHash = "sha256-UdFPKwRd5nBJ8TS3EnDdPA6YGhHdAFznUyAcxgc5NUc=";
+  postPatch = ''
+    patchShebangs cmd/internal/hook/testdata/*.sh
+  '';
 
-  doCheck = false;
+  vendorHash = "sha256-UdFPKwRd5nBJ8TS3EnDdPA6YGhHdAFznUyAcxgc5NUc=";
 
   subPackages = [ "." ];
 
@@ -28,6 +30,55 @@ buildGoModule (finalAttrs: {
     "-X main.version=${finalAttrs.version}"
   ];
 
+  checkFlags =
+    let
+      skippedTests = [
+        # Network access
+        "TestDNSProvider_addAndCleanupRecords"
+        "TestDNSProvider_Cleanup"
+        "TestDNSProvider_CleanUp"
+        "TestDNSProvider_CleanUp_delete"
+        "TestDNSProvider_Cleanup_emptyRecordset"
+        "TestDNSProvider_CleanUp_error"
+        "TestDNSProvider_CleanUp_multi"
+        "TestDNSProvider_Cleanup_private"
+        "TestDNSProvider_CleanUp_running"
+        "TestDNSProvider_CleanUp_update"
+        "TestDNSProvider_concurrentAddAndCleanupRecords"
+        "TestDNSProvider_FindZoneAndRecordName"
+        "TestDNSProvider_Present"
+        "TestDNSProvider_Present_add"
+        "TestDNSProvider_Present_compatibility"
+        "TestDNSProvider_Present_create"
+        "TestDNSProvider_Present_emptyZone"
+        "TestDNSProvider_Present_error"
+        "TestDNSProvider_Present_existing_TXT"
+        "TestDNSProvider_Present_multi"
+        "TestDNSProvider_Present_private"
+        "TestDNSProvider_Present_running"
+        "TestDNSProvider_Present_update"
+        "Test_findZone"
+        "TestNewNonceSource_notHoldingLockWhileMakingHTTPRequests"
+        "TestPresentNoExistingRR"
+        "TestPresentSkipExistingRR"
+        "TestPresentWithExistingRR"
+        "TestRESTProvider_CleanUp"
+        "TestRESTProvider_Present"
+        "TestSOAPProvider_CleanUp"
+        "TestSOAPProvider_Present"
+        "TestTokenTransport_RoundTrip"
+
+        # Requires interactive terminal input
+        "TestDNSProvider_manual"
+      ];
+    in
+    [
+      "-v"
+      "-cover"
+      "./..."
+      "-skip=^(${lib.concatStringsSep "|" (map (test: "${test}($|/)") skippedTests)})"
+    ];
+
   meta = {
     description = "Let's Encrypt client and ACME library written in Go";
     license = lib.licenses.mit;
