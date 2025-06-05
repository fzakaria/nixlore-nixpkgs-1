From: "eyJhb" <eyJhb@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/1] Revert "stalwart-mail: build against system jemalloc"
Date: Thu, 05 Jun 2025 13:11:38 +0000
Message-ID: <414235@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/414235
X-GitHub-Login: eyJhb
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

After the changes done in https://github.com/NixOS/nixpkgs/pull/411265 , I'm unable to build Stalwart at all from the unstable branch. I've tried on multiple systems (Intel and AMD), and have had other people try without any success.

If I revert these changes, I can build without any errors.

Tagging original PR owner and committer:

- @yuyuyureka
- @happysalada

Error log:
```
running 9 tests
test modules::html::tests::test_html_to_tokens_comment ... ok
test modules::html::tests::test_html_to_tokens_start_tag ... ok
test modules::html::tests::test_html_to_tokens_end_tag ... ok
test modules::html::tests::test_html_to_tokens_text ... ok
test modules::html::tests::test_html_to_tokens_mixed ... ok
test modules::pyzor::test::send_message ... ignored
test modules::html::tests::test_html_to_tokens_with_attributes ... ok
test modules::pyzor::test::message_pyzor ... ok
test modules::pyzor::test::digest_pyzor ... ok

test result: ok. 8 passed; 0 failed; 1 ignored; 0 measured; 0 filtered out; finished in 0.00s

     Running unittests src/main.rs (target/x86_64-unknown-linux-gnu/release/deps/stalwart-958a08e6dbe82a48)

running 0 tests

test result: ok. 0 passed; 0 failed; 0 ignored; 0 measured; 0 filtered out; finished in 0.00s

     Running unittests src/main.rs (target/x86_64-unknown-linux-gnu/release/deps/stalwart_cli-395efe8f936b92ea)

running 0 tests

test result: ok. 0 passed; 0 failed; 0 ignored; 0 measured; 0 filtered out; finished in 0.00s

     Running unittests src/lib.rs (target/x86_64-unknown-linux-gnu/release/deps/store-940b46dbbd812c2e)

running 2 tests
test fts::postings::tests::postings_match_positions ... ok
test write::bitpack::tests::bitpack_roundtrip ... ok

test result: ok. 2 passed; 0 failed; 0 ignored; 0 measured; 0 filtered out; finished in 0.00s

     Running unittests src/lib.rs (target/x86_64-unknown-linux-gnu/release/deps/tests-16eaaaccff7c1ed9)
free(): invalid pointer
error: test failed, to rerun pass `-p tests --lib`

Caused by:
  process didn't exit successfully: `/build/source/target/x86_64-unknown-linux-gnu/release/deps/tests-16eaaaccff7c1ed9 '--skip=directory::imap::imap_directory' '--skip=directory::internal::internal_directory' '--skip=directory::ldap::ldap_directory' '--skip=directory::sql::sql_directory' '--skip=directory::oidc::oidc_directory' '--skip=store::blob::blob_tests' '--skip=store::lookup::lookup_tests' '--skip=smtp::lookup::sql::lookup_sql' '--skip=directory::smtp::lmtp_directory' '--skip=imap::imap_tests' '--skip=jmap::jmap_tests' '--skip=smtp::inbound::data::data' '--skip=smtp::inbound::scripts::sieve_scripts' '--skip=smtp::outbound::lmtp::lmtp_delivery' '--skip=smtp::outbound::extensions::extensions' '--skip=smtp::outbound::smtp::smtp_delivery' '--skip=smtp::outbound::lmtp::lmtp_delivery' '--skip=smtp::queue::retry::queue_retry' '--skip=store::store_tests' '--skip=cluster::cluster_tests' '--skip=webdav::webdav_tests' '--skip=config::parser::tests::toml_parse' '--skip=backend::sqlite::pool::SqliteConnectionManager::with_init' '--skip=smtp::reporting::analyze::report_analyze' '--skip=smtp::inbound::dmarc::dmarc' '--skip=smtp::queue::concurrent::concurrent_queue' '--skip=smtp::inbound::auth::auth' '--skip=smtp::inbound::antispam::antispam' '--skip=smtp::inbound::vrfy::vrfy_expn' '--skip=smtp::management::queue::manage_queue'` (signal: 6, SIGABRT: process abort signal)
```
## Things done
Reverted changes made in #411265

- Built on platform(s)
  - [x] x86_64-linux
  - [ ] aarch64-linux
  - [ ] x86_64-darwin
  - [ ] aarch64-darwin
- For non-Linux: Is sandboxing enabled in `nix.conf`? (See [Nix manual](https://nixos.org/manual/nix/stable/command-ref/conf-file.html))
  - [ ] `sandbox = relaxed`
  - [ ] `sandbox = true`
- [ ] Tested, as applicable:
  - [NixOS test(s)](https://nixos.org/manual/nixos/unstable/index.html#sec-nixos-tests) (look inside [nixos/tests](https://github.com/NixOS/nixpkgs/blob/master/nixos/tests))
  - and/or [package tests](https://github.com/NixOS/nixpkgs/blob/master/pkgs/README.md#package-tests)
  - or, for functions and "core" functionality, tests in [lib/tests](https://github.com/NixOS/nixpkgs/blob/master/lib/tests) or [pkgs/test](https://github.com/NixOS/nixpkgs/blob/master/pkgs/test)
  - made sure NixOS tests are [linked](https://github.com/NixOS/nixpkgs/blob/master/pkgs/README.md#linking-nixos-module-tests-to-a-package) to the relevant packages
- [ ] Tested compilation of all packages that depend on this change using `nix-shell -p nixpkgs-review --run "nixpkgs-review rev HEAD"`. Note: all changes have to be committed, also see [nixpkgs-review usage](https://github.com/Mic92/nixpkgs-review#usage)
- [ ] Tested basic functionality of all binary files (usually in `./result/bin/`)
- [Nixpkgs 25.11 Release Notes](https://github.com/NixOS/nixpkgs/blob/master/doc/release-notes/rl-2511.section.md) (or backporting [24.11](https://github.com/NixOS/nixpkgs/blob/master/nixos/doc/release-notes/rl-2411.section.md) and [25.05](https://github.com/NixOS/nixpkgs/blob/master/doc/manual/release-notes/rl-2505.section.md) Nixpkgs Release notes)
  - [ ] (Package updates) Added a release notes entry if the change is major or breaking
- [NixOS 25.11 Release Notes](https://github.com/NixOS/nixpkgs/blob/master/nixos/doc/manual/release-notes/rl-2511.section.md) (or backporting [24.11](https://github.com/NixOS/nixpkgs/blob/master/nixos/doc/manual/release-notes/rl-2411.section.md) and [25.05](https://github.com/NixOS/nixpkgs/blob/master/nixos/doc/manual/release-notes/rl-2505.section.md) NixOS Release notes)
  - [ ] (Module updates) Added a release notes entry if the change is significant
  - [ ] (Module addition) Added a release notes entry if adding a new NixOS module
- [ ] Fits [CONTRIBUTING.md](https://github.com/NixOS/nixpkgs/blob/master/CONTRIBUTING.md).

---

Add a :+1: [reaction] to [pull requests you find important].

[reaction]: https://github.blog/2016-03-10-add-reactions-to-pull-requests-issues-and-comments/
[pull requests you find important]: https://github.com/NixOS/nixpkgs/pulls?q=is%3Aopen+sort%3Areactions-%2B1-desc

---
GitHub: https://github.com/NixOS/nixpkgs/pull/414235
base-commit: 47718fe8858fa4642cd6a4f0b5a1173bad9ce8df
