From: "@norpol" <2230917+norpol@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 4/5] stalwart-mail: 0.12.4 -> 0.13.1 migrate tests
Date: Tue, 15 Jul 2025 16:25:08 +0000
Message-ID: <425489.patch.b1247d635a5b@nixpkgs.nixlore.dev>
In-Reply-To: <425489@nixpkgs.nixlore.dev>
References: <425489@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/425489/commits/b1247d635a5b1fab02e90c5d8c824c7f72157f17
X-GitHub-Login: norpol
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 nixos/tests/stalwart/stalwart-mail-config.nix | 2 +-
 pkgs/by-name/st/stalwart-mail/package.nix     | 3 +++
 2 files changed, 4 insertions(+), 1 deletion(-)

diff --git a/nixos/tests/stalwart/stalwart-mail-config.nix b/nixos/tests/stalwart/stalwart-mail-config.nix
index 800090ab5949..cb2989033763 100644
--- a/nixos/tests/stalwart/stalwart-mail-config.nix
+++ b/nixos/tests/stalwart/stalwart-mail-config.nix
@@ -50,7 +50,7 @@ in
       storage.lookup = "rocksdb";
 
       session.rcpt.directory = "'in-memory'";
-      queue.outbound.next-hop = "'local'";
+      queue.strategy.route = "'local'";
 
       store."rocksdb" = {
         type = "rocksdb";
diff --git a/pkgs/by-name/st/stalwart-mail/package.nix b/pkgs/by-name/st/stalwart-mail/package.nix
index efce3a65c4ed..d91548954927 100644
--- a/pkgs/by-name/st/stalwart-mail/package.nix
+++ b/pkgs/by-name/st/stalwart-mail/package.nix
@@ -113,6 +113,9 @@ rustPlatform.buildRustPackage (finalAttrs: {
     #   left: [1, 2, 2]
     #  right: [1, 2, 3]
     "--skip=smtp::queue::retry::queue_retry"
+    # thread 'smtp::queue::virtualq::virtual_queue' panicked at /build/source/crates/store/src/dispatch/store.rs:548:14:
+    # called `Result::unwrap()` on an `Err` value: Error(Event { inner: Store(MysqlError), keys: [(Reason, String("Input/output error: Input/output error: Connection refused (os error 111)")), (CausedBy, String("crates/store/src/dispatch/store.rs:301"))] })
+    "--skip=smtp::queue::virtualq::virtual_queue"
     # Missing store type. Try running `STORE=<store_type> cargo test`: NotPresent
     "--skip=store::store_tests"
     # Missing store type. Try running `STORE=<store_type> cargo test`: NotPresent
