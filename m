From: "cafkafk" <cafkafk@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] ast-grep: 0.24.1 -> 0.26.3
Date: Mon, 15 Jul 2024 15:18:40 +0000
Message-ID: <327101.r2178009781@nixpkgs.nixlore.dev>
In-Reply-To: <327101@nixpkgs.nixlore.dev>
References: <327101@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/327101#pullrequestreview-2178009781
X-GitHub-Login: cafkafk
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This fails to build for me with
```
error: builder for '/nix/store/ghqpmgp2grl3nhghh0dhc5r167yvkgnc-ast-grep-0.25.0.drv' failed with exit code 101;
       last 25 log lines:
       > test verify::test_case::tests::test_verify_snapshot_without_existing ... ok
       > test verify::test_case::tests::test_verify_rule ... ok
       > test verify::test_case::tests::test_invalid ... ok
       > test print::interactive_print::test::test_open_editor ... ok
       > test run::test::test_run_with_strictness ... ok
       > test run::test::test_run_with_specific_lang ... ok
       > test scan::test::test_scan_with_inline_rules_diff ... ok
       > test scan::test::test_scan_with_inline_rules ... ok
       > test scan::test::test_run_with_config ... ok
       > test run::test::test_run_with_pattern ... ok
       >
       > failures:
       >
       > ---- lang::lang_globs::test::test_merge_with_globs stdout ----
       > thread 'lang::lang_globs::test::test_merge_with_globs' panicked at crates/cli/src/lang/lang_globs.rs:166:5:
       > assertion failed: html_types.matched("a.vue", false).is_whitelist()
       > note: run with `RUST_BACKTRACE=1` environment variable to display a backtrace
       >
       >
       > failures:
       >     lang::lang_globs::test::test_merge_with_globs
       >
       > test result: FAILED. 77 passed; 1 failed; 1 ignored; 0 measured; 1 filtered out; finished in 0.05s
       >
       > error: test failed, to rerun pass `-p ast-grep --lib`
       For full logs, run 'nix log /nix/store/ghqpmgp2grl3nhghh0dhc5r167yvkgnc-ast-grep-0.25.0.drv'.
```
