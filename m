From: "Antoine du Hamel" <duhamelantoine1995@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/3] nodejs_18: 18.20.4 -> 18.20.5
Date: Wed, 13 Nov 2024 17:38:52 +0000
Message-ID: <355715.patch.b7ea0dba7d09@nixpkgs.nixlore.dev>
In-Reply-To: <355715@nixpkgs.nixlore.dev>
References: <355715@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/355715/commits/b7ea0dba7d0955f7da78474ed37c9f304f69fd26
X-GitHub-Login: aduh95
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../web/nodejs/v18-openssl-3.0.14.patch       | 24 -------------------
 pkgs/development/web/nodejs/v18.nix           |  5 ++--
 2 files changed, 2 insertions(+), 27 deletions(-)
 delete mode 100644 pkgs/development/web/nodejs/v18-openssl-3.0.14.patch

diff --git a/pkgs/development/web/nodejs/v18-openssl-3.0.14.patch b/pkgs/development/web/nodejs/v18-openssl-3.0.14.patch
deleted file mode 100644
index b63fb8ad1303..000000000000
--- a/pkgs/development/web/nodejs/v18-openssl-3.0.14.patch
+++ /dev/null
@@ -1,24 +0,0 @@
-diff --git a/test/parallel/test-tls-alpn-server-client.js b/test/parallel/test-tls-alpn-server-client.js
-index 522dd34ad2..3f0ee2a0f9 100644
---- a/test/parallel/test-tls-alpn-server-client.js
-+++ b/test/parallel/test-tls-alpn-server-client.js
-@@ -195,7 +195,8 @@ function TestALPNCallback() {
- 
-     // Callback picks 2nd preference => undefined => ALPN rejected:
-     assert.strictEqual(results[1].server, undefined);
--    assert.strictEqual(results[1].client.error.code, 'ECONNRESET');
-+    const allowedErrors = ['ECONNRESET', 'ERR_SSL_TLSV1_ALERT_NO_APPLICATION_PROTOCOL'];
-+    assert.ok(allowedErrors.includes(results[1].client.error.code), `'${results[1].client.error.code}' was not one of ${allowedErrors}.`);
- 
-     TestBadALPNCallback();
-   });
-@@ -218,7 +219,8 @@ function TestBadALPNCallback() {
-   runTest(clientsOptions, serverOptions, function(results) {
-     // Callback returns 'http/5' => doesn't match client ALPN => error & reset
-     assert.strictEqual(results[0].server, undefined);
--    assert.strictEqual(results[0].client.error.code, 'ECONNRESET');
-+    const allowedErrors = ['ECONNRESET', 'ERR_SSL_TLSV1_ALERT_NO_APPLICATION_PROTOCOL'];
-+    assert.ok(allowedErrors.includes(results[0].client.error.code), `'${results[0].client.error.code}' was not one of ${allowedErrors}.`);
- 
-     TestALPNOptionsCallback();
-   });
diff --git a/pkgs/development/web/nodejs/v18.nix b/pkgs/development/web/nodejs/v18.nix
index ab2edcf5e8c9..c961cfd0ee1d 100644
--- a/pkgs/development/web/nodejs/v18.nix
+++ b/pkgs/development/web/nodejs/v18.nix
@@ -23,8 +23,8 @@ let
 in
 buildNodejs {
   inherit enableNpm;
-  version = "18.20.4";
-  sha256 = "sha256-p2x+oblq62ljoViAYmDICUtiRNZKaWUp0CBUe5qVyio=";
+  version = "18.20.5";
+  sha256 = "76037b9bad0ab9396349282dbfcec1b872ff7bd8c8d698853bebd982940858bf";
   patches = [
     ./disable-darwin-v8-system-instrumentation.patch
     ./bypass-darwin-xcrun-node16.patch
@@ -32,7 +32,6 @@ buildNodejs {
     ./node-npm-build-npm-package-logic.patch
     ./trap-handler-backport.patch
     ./use-correct-env-in-tests.patch
-    ./v18-openssl-3.0.14.patch
     (fetchpatch2 {
       url = "https://github.com/nodejs/node/commit/534c122de166cb6464b489f3e6a9a544ceb1c913.patch";
       hash = "sha256-4q4LFsq4yU1xRwNsM1sJoNVphJCnxaVe2IyL6AeHJ/I=";
