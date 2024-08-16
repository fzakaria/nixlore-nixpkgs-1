From: "smancill" <smancill@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] fh: 0.1.10 -> 0.1.16, fix build
Date: Fri, 16 Aug 2024 23:37:10 +0000
Message-ID: <331327.c2294450668@nixpkgs.nixlore.dev>
In-Reply-To: <331327@nixpkgs.nixlore.dev>
References: <331327@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/331327#issuecomment-2294450668
X-GitHub-Login: smancill
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

It builds on Darwin if I add `darwin.apple_sdk.frameworks.SystemConfiguration` to `buildInputs`, but then the tests fail:

Log:
```
fh> running 18 tests
fh> test cli::cmd::add::flake::test::test_flake_4_add_new_input_before_existing_outputs ... ok
fh> test cli::cmd::apply::tests::test_parse_output_ref ... ok
fh> test cli::cmd::add::flake::test::test_flake_2_rewrite_simple_flake_input ... ok
fh> test cli::cmd::add::flake::test::test_flake_6_doesnt_duplicate_outputs_args ... ok
fh> test cli::cmd::add::flake::test::test_flake_3_rewriting_various_input_formats ... ok
fh> test cli::cmd::add::flake::test::test_flake_1_rewrite_less_simple_flake_input ... ok
fh> test cli::cmd::add::flake::test::test_flake_5_insert_input_into_stylized_inputs_attrs ... ok
fh> test cli::cmd::convert::test::old_flakehub_to_new_flakehub ... ok
fh> test cli::cmd::add::flake::test::test_flake_7_inserts_at_the_bottom ... ok
fh> test cli::cmd::convert::test::nixpkgs_to_flakehub ... FAILED
fh> test cli::cmd::convert::test::nixpkgs_release_to_flakehub ... FAILED
fh> test cli::cmd::tests::flakehub_url_macro ... ok
fh> test cli::cmd::eject::test::flakehub_nixpkgs_to_github ... FAILED
fh> test cli::cmd::eject::test::test_flake8_eject ... FAILED
fh> test cli::cmd::eject::test::versioned_flakehub_to_github ... FAILED
fh> test cli::cmd::eject::test::flakehub_to_github ... FAILED
fh> test cli::cmd::convert::test::test_nixpkgs_from_registry ... FAILED
fh> test cli::cmd::convert::test::test_flake1_convert ... FAILED
fh> failures:
fh> ---- cli::cmd::convert::test::nixpkgs_to_flakehub stdout ----
fh> thread 'cli::cmd::convert::test::nixpkgs_to_flakehub' panicked at /private/tmp/nix-build-fh-0.1.16.drv-0/fh-0.1.16-vendor.tar.gz/system-configuration/src/dynamic_store.rs:154:1:
fh> Attempted to create a NULL object.
fh> note: run with `RUST_BACKTRACE=1` environment variable to display a backtrace
fh> ---- cli::cmd::convert::test::nixpkgs_release_to_flakehub stdout ----
fh> thread 'cli::cmd::convert::test::nixpkgs_release_to_flakehub' panicked at /private/tmp/nix-build-fh-0.1.16.drv-0/fh-0.1.16-vendor.tar.gz/once_cell/src/lib.rs:1311:25:
fh> Lazy instance has previously been poisoned
fh> ---- cli::cmd::eject::test::flakehub_nixpkgs_to_github stdout ----
fh> thread 'cli::cmd::eject::test::flakehub_nixpkgs_to_github' panicked at /private/tmp/nix-build-fh-0.1.16.drv-0/fh-0.1.16-vendor.tar.gz/once_cell/src/lib.rs:1311:25:
fh> Lazy instance has previously been poisoned
fh> ---- cli::cmd::eject::test::test_flake8_eject stdout ----
fh> thread 'cli::cmd::eject::test::test_flake8_eject' panicked at /private/tmp/nix-build-fh-0.1.16.drv-0/fh-0.1.16-vendor.tar.gz/once_cell/src/lib.rs:1311:25:
fh> Lazy instance has previously been poisoned
fh> ---- cli::cmd::eject::test::versioned_flakehub_to_github stdout ----
fh> thread 'cli::cmd::eject::test::versioned_flakehub_to_github' panicked at /private/tmp/nix-build-fh-0.1.16.drv-0/fh-0.1.16-vendor.tar.gz/once_cell/src/lib.rs:1311:25:
fh> Lazy instance has previously been poisoned
fh> ---- cli::cmd::eject::test::flakehub_to_github stdout ----
fh> thread 'cli::cmd::eject::test::flakehub_to_github' panicked at /private/tmp/nix-build-fh-0.1.16.drv-0/fh-0.1.16-vendor.tar.gz/once_cell/src/lib.rs:1311:25:
fh> Lazy instance has previously been poisoned
fh> ---- cli::cmd::convert::test::test_nixpkgs_from_registry stdout ----
fh> thread 'cli::cmd::convert::test::test_nixpkgs_from_registry' panicked at /private/tmp/nix-build-fh-0.1.16.drv-0/fh-0.1.16-vendor.tar.gz/once_cell/src/lib.rs:1311:25:
fh> Lazy instance has previously been poisoned
fh> ---- cli::cmd::convert::test::test_flake1_convert stdout ----
fh> thread 'cli::cmd::convert::test::test_flake1_convert' panicked at /private/tmp/nix-build-fh-0.1.16.drv-0/fh-0.1.16-vendor.tar.gz/once_cell/src/lib.rs:1311:25:
fh> Lazy instance has previously been poisoned
fh> failures:
fh>     cli::cmd::convert::test::nixpkgs_release_to_flakehub
fh>     cli::cmd::convert::test::nixpkgs_to_flakehub
fh>     cli::cmd::convert::test::test_flake1_convert
fh>     cli::cmd::convert::test::test_nixpkgs_from_registry
fh>     cli::cmd::eject::test::flakehub_nixpkgs_to_github
fh>     cli::cmd::eject::test::flakehub_to_github
fh>     cli::cmd::eject::test::test_flake8_eject
fh>     cli::cmd::eject::test::versioned_flakehub_to_github
fh> test result: FAILED. 10 passed; 8 failed; 0 ignored; 0 measured; 0 filtered out; finished in 0.01s
fh> error: test failed, to rerun pass `--bin fh`
error: builder for '/nix/store/3v0zxn4r38y7ak22iwwwsdglsl3h8jq8-fh-0.1.16.drv' failed with exit code 101
```
