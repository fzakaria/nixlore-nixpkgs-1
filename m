From: "kachick" <kachick@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] dprint: 0.48.0 -> 0.49.0 with fixing the checkPhase
Date: Thu, 20 Feb 2025 06:15:04 +0000
Message-ID: <382541.c2670560937@nixpkgs.nixlore.dev>
In-Reply-To: <382541@nixpkgs.nixlore.dev>
References: <382541@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/382541#issuecomment-2670560937
X-GitHub-Login: kachick
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This is the log when I tested. So, the result is flaky now?

dprint-aarch64-darwin.log
```
Running phase: unpackPhase
@nix { "action": "setPhase", "phase": "unpackPhase" }
unpacking source archive /nix/store/zk3xmim5h64affq9hkflwxv30xyanhjn-source
source root is source
Executing cargoSetupPostUnpackHook
Finished cargoSetupPostUnpackHook
Running phase: patchPhase
@nix { "action": "setPhase", "phase": "patchPhase" }
Executing cargoSetupPostPatchHook
Validating consistency between /private/tmp/nix-build-dprint-0.49.0.drv-0/source/Cargo.lock and /private/tmp/nix-build-dprint-0.49.0.drv-0/dp
rint-0.49.0-vendor/Cargo.lock
Finished cargoSetupPostPatchHook
Running phase: updateAutotoolsGnuConfigScriptsPhase
@nix { "action": "setPhase", "phase": "updateAutotoolsGnuConfigScriptsPhase" }
Running phase: configurePhase
@nix { "action": "setPhase", "phase": "configurePhase" }
Running phase: buildPhase
@nix { "action": "setPhase", "phase": "buildPhase" }
Executing cargoBuildHook
cargoBuildHook flags: -j 3 --target aarch64-apple-darwin --offline --profile release
   Compiling proc-macro2 v1.0.92
   Compiling unicode-ident v1.0.12
   Compiling libc v0.2.167
   Compiling version_check v0.9.4
   Compiling quote v1.0.36
   Compiling shlex v1.3.0
   Compiling syn v2.0.90
   Compiling cfg-if v1.0.0
   Compiling jobserver v0.1.31
   Compiling once_cell v1.19.0
   Compiling cc v1.2.2
   Compiling typenum v1.17.0
   Compiling generic-array v0.14.7
   Compiling autocfg v1.3.0
   Compiling ahash v0.8.11
   Compiling allocator-api2 v0.2.18
   Compiling pkg-config v0.3.30
   Compiling zerocopy v0.7.34
   Compiling serde v1.0.203
   Compiling hashbrown v0.14.5
   Compiling memchr v2.7.4
   Compiling equivalent v1.0.1
   Compiling crossbeam-utils v0.8.20
   Compiling getrandom v0.2.15
   Compiling smallvec v1.13.2
   Compiling zstd-sys v2.0.10+zstd.1.5.6
   Compiling serde_derive v1.0.203
   Compiling ring v0.17.8
   Compiling lock_api v0.4.12
   Compiling syn v1.0.109
   Compiling scopeguard v1.2.0
   Compiling parking_lot_core v0.9.10
   Compiling log v0.4.21
   Compiling crypto-common v0.1.6
   Compiling subtle v2.5.0
   Compiling pin-project-lite v0.2.14
   Compiling zeroize_derive v1.4.2
   Compiling block-buffer v0.10.4
   Compiling rand_core v0.6.4
   Compiling bzip2-sys v0.1.11+1.0.8
   Compiling ppv-lite86 v0.2.17
   Compiling zstd-safe v7.1.0
   Compiling byteorder v1.5.0
   Compiling bytes v1.6.0
   Compiling rand_chacha v0.3.1
   Compiling indexmap v2.2.6
   Compiling digest v0.10.7
...skipping...
test utils::resolve_url_or_file_path::tests::should_resolve_home_dir ... ok
test plugins::implementations::test::should_support_host_format_cancellation ... ok
test utils::update_checker::test::gets_if_not_out_of_date ... ok
test utils::update_checker::test::gets_latest_cli_version_if_out_of_date ... ok
test utils::update_checker::test::gets_latest_cli_version_valid ... ok
test utils::update_checker::test::is_out_of_date_err ... ok
test utils::update_checker::test::is_out_of_date_invalid ... ok
test utils::url::test::test_agent_store ... ok
test plugins::implementations::test::should_support_shutdown_during_indefinite_host_formatting ... ok
test utils::unsync::test::semaphore ... ok
test utils::url::test::unsafe_ignore_cert ... ok

test result: ok. 312 passed; 0 failed; 0 ignored; 0 measured; 4 filtered out; finished in 1.71s

     Running unittests src/lib.rs (target/aarch64-apple-darwin/release/deps/dprint_core-c83743e72646354d)

running 39 tests
test configuration::test::add_diagnostic_for_renamed_property ... ok
test configuration::test::get_default_config_when_empty ... ok
test configuration::test::add_diagnostic_for_renamed_property_when_already_exists ... ok
test configuration::test::get_diagnostic_for_excess_property ... ok
test configuration::test::get_diagnostic_for_invalid_enum_config ... ok
test configuration::test::get_diagnostic_for_invalid_primitive ... ok
test configuration::test::get_values_when_filled ... ok
test formatting::collections::vec_u32_map::test::support_map_with_valued_none ... ok
test formatting::collections::vec_u32_map::test::support_u32_bool_map ... ok
test formatting::infinite_reevaluation_protection::test::should_keep_track_flipping_reevaluation ... ok
test formatting::collections::vec_u32_map::test::panic_with_map_with_valued_none_and_max_val - should panic ... ok
test formatting::infinite_reevaluation_protection::test::should_reset_after_not_flipping ... ok
test formatting::print::test::test_format_in_format ... ok
test formatting::utils::string_utils::tests::should_get_column_for_first_line ... ok
test formatting::utils::string_utils::tests::should_get_column_for_second_line ... ok
test formatting::utils::string_utils::tests::should_display_when_there_are_three_lines ... ok
test formatting::utils::string_utils::tests::should_get_column_for_start_of_line ... ok
test formatting::utils::string_utils::tests::should_get_column_for_start_of_text ... ok
test formatting::utils::string_utils::tests::should_get_last_line_when_above_length ... ok
test formatting::utils::string_utils::tests::should_get_line_number_of_single_line ... ok
test formatting::utils::string_utils::tests::should_get_line_when_at_first_pos_on_line ... ok
test formatting::utils::string_utils::tests::should_get_line_when_at_last_pos_on_line ... ok
test formatting::utils::string_utils::tests::should_get_range_highlight_for_full_text_multi_lines ... ok
test formatting::utils::string_utils::tests::should_get_range_highlight_for_full_text_one_line ... ok
test formatting::utils::string_utils::tests::should_get_range_highlight_on_multi_lines_within ... ok
test formatting::utils::string_utils::tests::should_get_range_highlight_on_second_line ... ok
test formatting::utils::string_utils::tests::should_get_range_highlight_on_one_line ... ok
test formatting::utils::string_utils::tests::should_handle_multi_byte_characters_on_the_first_line ... ok
test formatting::utils::string_utils::tests::should_handle_multi_byte_characters_on_the_second_line ... ok
test formatting::utils::string_utils::tests::should_handle_multi_byte_chars ... ok
test formatting::utils::string_utils::tests::should_ignore_when_there_are_more_than_three_lines ... ok
test formatting::utils::string_utils::tests::should_show_only_ten_chars_of_last_line ... ok
test formatting::utils::string_utils::tests::should_show_only_twenty_chars_of_first_line ... ok
test formatting::writer::test::markexpectnewline_writesnewline ... ok
test formatting::writer::test::write_indented_writes ... ok
test formatting::writer::test::write_multiple_lines_writes ... ok
test formatting::writer::test::write_singleindent_writes ... ok
test formatting::writer::test::write_singleword_writes ... ok
test plugins::process::parent_process_checker::test::should_tell_when_process_active ... ok

test result: ok. 39 passed; 0 failed; 0 ignored; 0 measured; 0 filtered out; finished in 0.00s

     Running tests/reevaluation_protection_test.rs (target/aarch64-apple-darwin/release/deps/reevaluation_protection_test-02a6dcaf63de3799)

running 1 test
test should_stabilize_after_reevaluation_flipping ... ok

test result: ok. 1 passed; 0 failed; 0 ignored; 0 measured; 0 filtered out; finished in 0.00s

     Running tests/sample_example_test.rs (target/aarch64-apple-darwin/release/deps/sample_example_test-52385b9140dfdd06)

running 4 tests
test it_formats_as_multi_line_when_first_item_on_different_line_than_expr ... ok
test it_formats_as_single_line_when_exceeding_print_width_with_only_one_item ... ok
test it_formats_as_multi_line_when_items_exceed_print_width ... ok
test it_formats_when_does_not_exceed_line ... ok

test result: ok. 4 passed; 0 failed; 0 ignored; 0 measured; 0 filtered out; finished in 0.00s

     Running tests/tracing_test.rs (target/aarch64-apple-darwin/release/deps/tracing_test-d09902882495b601)

running 0 tests

test result: ok. 0 passed; 0 failed; 0 ignored; 0 measured; 0 filtered out; finished in 0.00s

     Running unittests src/lib.rs (target/release/deps/dprint_core_macros-deb1a6a661f22e27)

running 0 tests

test result: ok. 0 passed; 0 failed; 0 ignored; 0 measured; 0 filtered out; finished in 0.00s

     Running unittests src/lib.rs (target/aarch64-apple-darwin/release/deps/dprint_development-78bff428314e42d0)

running 4 tests
test spec_parser::tests::it_parses_with_config ... ok
test spec_parser::tests::it_parses ... ok
test spec_parser::tests::it_parses_markdown ... ok
test spec_parser::tests::it_parses_with_file_name ... ok

test result: ok. 4 passed; 0 failed; 0 ignored; 0 measured; 0 filtered out; finished in 0.00s

     Running unittests src/main.rs (target/aarch64-apple-darwin/release/deps/test_process_plugin-7509d01a1c673dea)

running 0 tests

test result: ok. 0 passed; 0 failed; 0 ignored; 0 measured; 0 filtered out; finished in 0.00s

   Doc-tests dprint_core

running 0 tests

test result: ok. 0 passed; 0 failed; 0 ignored; 0 measured; 0 filtered out; finished in 0.00s

   Doc-tests dprint_core_macros

running 0 tests

test result: ok. 0 passed; 0 failed; 0 ignored; 0 measured; 0 filtered out; finished in 0.00s

   Doc-tests dprint_development

running 0 tests

test result: ok. 0 passed; 0 failed; 0 ignored; 0 measured; 0 filtered out; finished in 0.00s

Finished cargoCheckHook
checkPhase completed in 1 minutes 31 seconds
Running phase: installPhase
@nix { "action": "setPhase", "phase": "installPhase" }
Executing cargoInstallHook
Finished cargoInstallHook
Running phase: fixupPhase
@nix { "action": "setPhase", "phase": "fixupPhase" }
checking for references to /private/tmp/nix-build-dprint-0.49.0.drv-0/ in /nix/store/2fpkwpajnfa36nssl74h1b2sczn27q54-dprint-0.49.0...
patching script interpreter paths in /nix/store/2fpkwpajnfa36nssl74h1b2sczn27q54-dprint-0.49.0
stripping (with command strip and flags -S) in  /nix/store/2fpkwpajnfa36nssl74h1b2sczn27q54-dprint-0.49.0/bin
```
