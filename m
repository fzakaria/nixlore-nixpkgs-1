From: "@norpol" <2230917+norpol@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 5/5] stalwart-mail: chore DRY code a bit
Date: Tue, 15 Jul 2025 16:25:09 +0000
Message-ID: <425489.patch.bf2c573a869f@nixpkgs.nixlore.dev>
In-Reply-To: <425489@nixpkgs.nixlore.dev>
References: <425489@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/425489/commits/bf2c573a869f0c4fb2a0aa7587a1b2b44a47a80d
X-GitHub-Login: norpol
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/st/stalwart-mail/package.nix | 68 +++++++++++------------
 1 file changed, 34 insertions(+), 34 deletions(-)

diff --git a/pkgs/by-name/st/stalwart-mail/package.nix b/pkgs/by-name/st/stalwart-mail/package.nix
index d91548954927..f22a683eefc3 100644
--- a/pkgs/by-name/st/stalwart-mail/package.nix
+++ b/pkgs/by-name/st/stalwart-mail/package.nix
@@ -75,86 +75,86 @@ rustPlatform.buildRustPackage (finalAttrs: {
       --replace "__PATH__" "$out"
   '';
 
-  checkFlags = [
+  checkFlags = lib.forEach [
     # Require running mysql, postgresql daemon
-    "--skip=directory::imap::imap_directory"
-    "--skip=directory::internal::internal_directory"
-    "--skip=directory::ldap::ldap_directory"
-    "--skip=directory::sql::sql_directory"
-    "--skip=directory::oidc::oidc_directory"
-    "--skip=store::blob::blob_tests"
-    "--skip=store::lookup::lookup_tests"
-    "--skip=smtp::lookup::sql::lookup_sql"
+    "directory::imap::imap_directory"
+    "directory::internal::internal_directory"
+    "directory::ldap::ldap_directory"
+    "directory::sql::sql_directory"
+    "directory::oidc::oidc_directory"
+    "store::blob::blob_tests"
+    "store::lookup::lookup_tests"
+    "smtp::lookup::sql::lookup_sql"
     # thread 'directory::smtp::lmtp_directory' panicked at tests/src/store/mod.rs:122:44:
     # called `Result::unwrap()` on an `Err` value: Os { code: 2, kind: NotFound, message: "No such file or directory" }
-    "--skip=directory::smtp::lmtp_directory"
+    "directory::smtp::lmtp_directory"
     # thread 'imap::imap_tests' panicked at tests/src/imap/mod.rs:436:14:
     # Missing store type. Try running `STORE=<store_type> cargo test`: NotPresent
-    "--skip=imap::imap_tests"
+    "imap::imap_tests"
     # thread 'jmap::jmap_tests' panicked at tests/src/jmap/mod.rs:303:14:
     # Missing store type. Try running `STORE=<store_type> cargo test`: NotPresent
-    "--skip=jmap::jmap_tests"
+    "jmap::jmap_tests"
     # Failed to read system DNS config: io error: No such file or directory (os error 2)
-    "--skip=smtp::inbound::data::data"
+    "smtp::inbound::data::data"
     # Expected "X-My-Header: true" but got Received: from foobar.net (unknown [10.0.0.123])
-    "--skip=smtp::inbound::scripts::sieve_scripts"
+    "smtp::inbound::scripts::sieve_scripts"
     # thread 'smtp::outbound::lmtp::lmtp_delivery' panicked at tests/src/smtp/session.rs:313:13:
     # Expected "<invalid@domain.org> (failed to lookup" but got From: "Mail Delivery Subsystem" <MAILER-DAEMON@localhost>
-    "--skip=smtp::outbound::lmtp::lmtp_delivery"
+    "smtp::outbound::lmtp::lmtp_delivery"
     # thread 'smtp::outbound::extensions::extensions' panicked at tests/src/smtp/inbound/mod.rs:45:23:
     # No queue event received.
-    "--skip=smtp::outbound::extensions::extensions"
+    "smtp::outbound::extensions::extensions"
     # panicked at tests/src/smtp/outbound/smtp.rs:173:5:
-    "--skip=smtp::outbound::smtp::smtp_delivery"
+    "smtp::outbound::smtp::smtp_delivery"
     # panicked at tests/src/smtp/outbound/lmtp.rs
-    "--skip=smtp::outbound::lmtp::lmtp_delivery"
+    "smtp::outbound::lmtp::lmtp_delivery"
     # thread 'smtp::queue::retry::queue_retry' panicked at tests/src/smtp/queue/retry.rs:119:5:
     # assertion `left == right` failed
     #   left: [1, 2, 2]
     #  right: [1, 2, 3]
-    "--skip=smtp::queue::retry::queue_retry"
+    "smtp::queue::retry::queue_retry"
     # thread 'smtp::queue::virtualq::virtual_queue' panicked at /build/source/crates/store/src/dispatch/store.rs:548:14:
     # called `Result::unwrap()` on an `Err` value: Error(Event { inner: Store(MysqlError), keys: [(Reason, String("Input/output error: Input/output error: Connection refused (os error 111)")), (CausedBy, String("crates/store/src/dispatch/store.rs:301"))] })
-    "--skip=smtp::queue::virtualq::virtual_queue"
+    "smtp::queue::virtualq::virtual_queue"
     # Missing store type. Try running `STORE=<store_type> cargo test`: NotPresent
-    "--skip=store::store_tests"
+    "store::store_tests"
     # Missing store type. Try running `STORE=<store_type> cargo test`: NotPresent
-    "--skip=cluster::cluster_tests"
+    "cluster::cluster_tests"
     # Missing store type. Try running `STORE=<store_type> cargo test`: NotPresent
-    "--skip=webdav::webdav_tests"
+    "webdav::webdav_tests"
     # thread 'config::parser::tests::toml_parse' panicked at crates/utils/src/config/parser.rs:463:58:
     # called `Result::unwrap()` on an `Err` value: "Expected ['\\n'] but found '!' in value at line 70."
-    "--skip=config::parser::tests::toml_parse"
+    "config::parser::tests::toml_parse"
     # error[E0432]: unresolved import `r2d2_sqlite`
     # use of undeclared crate or module `r2d2_sqlite`
-    "--skip=backend::sqlite::pool::SqliteConnectionManager::with_init"
+    "backend::sqlite::pool::SqliteConnectionManager::with_init"
     # thread 'smtp::reporting::analyze::report_analyze' panicked at tests/src/smtp/reporting/analyze.rs:88:5:
     # assertion `left == right` failed
     #   left: 0
     #  right: 12
-    "--skip=smtp::reporting::analyze::report_analyze"
+    "smtp::reporting::analyze::report_analyze"
     # thread 'smtp::inbound::dmarc::dmarc' panicked at tests/src/smtp/inbound/mod.rs:59:26:
     # Expected empty queue but got Reload
-    "--skip=smtp::inbound::dmarc::dmarc"
+    "smtp::inbound::dmarc::dmarc"
     # thread 'smtp::queue::concurrent::concurrent_queue' panicked at tests/src/smtp/inbound/mod.rs:65:9:
     # assertion `left == right` failed
-    "--skip=smtp::queue::concurrent::concurrent_queue"
+    "smtp::queue::concurrent::concurrent_queue"
     # Failed to read system DNS config: io error: No such file or directory (os error 2)
-    "--skip=smtp::inbound::auth::auth"
+    "smtp::inbound::auth::auth"
     # Failed to read system DNS config: io error: No such file or directory (os error 2)
-    "--skip=smtp::inbound::antispam::antispam"
+    "smtp::inbound::antispam::antispam"
     # Failed to read system DNS config: io error: No such file or directory (os error 2)
-    "--skip=smtp::inbound::vrfy::vrfy_expn"
+    "smtp::inbound::vrfy::vrfy_expn"
     # thread 'smtp::management::queue::manage_queue' panicked at tests/src/smtp/inbound/mod.rs:45:23:
     # No queue event received.
     # NOTE: Test unreliable on high load systems
-    "--skip=smtp::management::queue::manage_queue"
+    "smtp::management::queue::manage_queue"
     # thread 'responses::tests::parse_responses' panicked at crates/dav-proto/src/responses/mod.rs:671:17:
     # assertion `left == right` failed: failed for 008.xml
     #   left: ElementEnd
     #  right: Bytes([...])
-    "--skip=responses::tests::parse_responses"
-  ];
+    "responses::tests::parse_responses"
+  ] (test: "--skip=${test}");
 
   doCheck = !(stdenv.hostPlatform.isLinux && stdenv.hostPlatform.isAarch64);
 
