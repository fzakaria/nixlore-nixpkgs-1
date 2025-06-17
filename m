From: "GaetanLepage" <GaetanLepage@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] deno: 2.3.5 -> 2.3.6, fix tests
Date: Tue, 17 Jun 2025 11:32:59 +0000
Message-ID: <416177.c2980005402@nixpkgs.nixlore.dev>
In-Reply-To: <416177@nixpkgs.nixlore.dev>
References: <416177@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/416177#issuecomment-2980005402
X-GitHub-Login: GaetanLepage
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## `nixpkgs-review` result

Generated using [`nixpkgs-review`](https://github.com/Mic92/nixpkgs-review).

Command: `nixpkgs-review pr 416177`
Commit: `876eab68fc5c052477bc9063df223f6344750c94`

---
### `x86_64-linux`

  :x: 1 package failed to build:

- denort

  :white_check_mark: 11 packages built:

- deno
- era
- gleam
- quarto
- quartoMinimal
- rstudio
- rstudio-server
- rstudioServerWrapper
- rstudioWrapper
- silverbullet
- windmill

---
### `aarch64-linux`

  :x: 1 package failed to build:

- denort

  :white_check_mark: 11 packages built:

- deno
- era
- gleam
- quarto
- quartoMinimal
- rstudio
- rstudio-server
- rstudioServerWrapper
- rstudioWrapper
- silverbullet
- windmill

---
### `x86_64-darwin`

  :x: 2 packages failed to build:

- denort
- gleam

  :white_check_mark: 7 packages built:

- deno
- era
- quarto
- quartoMinimal
- rstudio
- rstudioWrapper
- silverbullet

---
### `aarch64-darwin`

  :x: 1 package failed to build:

- denort

  :white_check_mark: 8 packages built:

- deno
- era
- gleam
- quarto
- quartoMinimal
- rstudio
- rstudioWrapper
- silverbullet

---

Error logs: `x86_64-linux`

denort
<pre>   Compiling env_logger v0.11.6
   Compiling deno_npm_installer v0.2.0 (/build/source/resolvers/npm_installer)
   Compiling libsui v0.10.0
warning: `deno_runtime` (lib) generated 1 warning
   Compiling deno_snapshots v0.22.0 (/build/source/cli/snapshot)
   Compiling denort v2.3.6 (/build/source/cli/rt)
    Finished `release` profile [optimized + debuginfo] target(s) in 11m 22s
/build/source
Executing cargoInstallPostBuildHook
Finished cargoInstallPostBuildHook
Finished cargoBuildHook
buildPhase completed in 11 minutes 23 seconds
Running phase: checkPhase
Executing cargoCheckHook
/build/source/cli/rt /build/source
cargoCheckHook flags: -j 12 --profile release --target x86_64-unknown-linux-gnu --offline --test integration_tests -- --skip=check::ts_no_recheck_on_redirect --skip=js_unit_tests::quic_test --skip=js_unit_tests::net_test --skip=node_unit_tests::http_test --skip=node_unit_tests::http2_test --skip=node_unit_tests::net_test --skip=node_unit_tests::tls_test --skip=npm::lock_file_lock_write --skip=js_unit_tests::webgpu_test --skip=js_unit_tests::jupyter_test --skip=specs::permission::proc_self_fd --skip=init::init_subcommand_serve --skip=serve::deno_serve_parallel --skip=js_unit_tests::stat_test --skip=repl::pty_complete_imports_no_panic_empty_specifier
error: no test target named `integration_tests`.
Available test targets:
    integration
</pre>

---

Error logs: `aarch64-linux`

denort
<pre>   |
62 |   metrics_enabled: bool,
   |   ^^^^^^^^^^^^^^^ help: if this is intentional, prefix it with an underscore: `_metrics_enabled`
   |
   = note: `#[warn(unused_variables)]` on by default

warning: `deno_runtime` (lib) generated 1 warning
   Compiling deno_snapshots v0.22.0 (/build/source/cli/snapshot)
   Compiling denort v2.3.6 (/build/source/cli/rt)
    Finished `release` profile [optimized + debuginfo] target(s) in 12m 03s
/build/source
Executing cargoInstallPostBuildHook
Finished cargoInstallPostBuildHook
Finished cargoBuildHook
buildPhase completed in 12 minutes 3 seconds
Running phase: checkPhase
Executing cargoCheckHook
/build/source/cli/rt /build/source
cargoCheckHook flags: -j 40 --profile release --target aarch64-unknown-linux-gnu --offline --test integration_tests --lib -- --skip=check::ts_no_recheck_on_redirect --skip=js_unit_tests::quic_test --skip=js_unit_tests::net_test --skip=node_unit_tests::http_test --skip=node_unit_tests::http2_test --skip=node_unit_tests::net_test --skip=node_unit_tests::tls_test --skip=npm::lock_file_lock_write --skip=js_unit_tests::webgpu_test --skip=js_unit_tests::jupyter_test --skip=specs::permission::proc_self_fd --skip=init::init_subcommand_serve --skip=serve::deno_serve_parallel --skip=js_unit_tests::stat_test --skip=repl::pty_complete_imports_no_panic_empty_specifier
error: no library targets found in package `denort`</pre>

---

Error logs: `x86_64-darwin`

denort
<pre>   Compiling deno_snapshots v0.22.0 (/private/tmp/nix-build-denort-2.3.6.drv-1/source/cli/snapshot)
   Compiling deno_npm_cache v0.26.0 (/private/tmp/nix-build-denort-2.3.6.drv-1/source/resolvers/npm_cache)
   Compiling env_filter v0.1.3
   Compiling humantime v2.1.0
   Compiling deno_lib v0.25.0 (/private/tmp/nix-build-denort-2.3.6.drv-1/source/cli/lib)
   Compiling env_logger v0.11.6
   Compiling deno_npm_installer v0.2.0 (/private/tmp/nix-build-denort-2.3.6.drv-1/source/resolvers/npm_installer)
   Compiling denort v2.3.6 (/private/tmp/nix-build-denort-2.3.6.drv-1/source/cli/rt)
   Compiling libsui v0.10.0
    Finished `release` profile [optimized + debuginfo] target(s) in 30m 42s
/private/tmp/nix-build-denort-2.3.6.drv-1/source
Executing cargoInstallPostBuildHook
Finished cargoInstallPostBuildHook
Finished cargoBuildHook
buildPhase completed in 34 minutes 21 seconds
Running phase: checkPhase
Executing cargoCheckHook
/private/tmp/nix-build-denort-2.3.6.drv-1/source/cli/rt /private/tmp/nix-build-denort-2.3.6.drv-1/source
cargoCheckHook flags: -j 5 --profile release --target x86_64-apple-darwin --offline --test integration_tests --lib -- --skip=check::ts_no_recheck_on_redirect --skip=js_unit_tests::quic_test --skip=js_unit_tests::net_test --skip=node_unit_tests::http_test --skip=node_unit_tests::http2_test --skip=node_unit_tests::net_test --skip=node_unit_tests::tls_test --skip=npm::lock_file_lock_write --skip=js_unit_tests::webgpu_test --skip=js_unit_tests::jupyter_test --skip=specs::permission::proc_self_fd --skip=init::init_subcommand_serve --skip=serve::deno_serve_parallel --skip=js_unit_tests::stat_test --skip=repl::pty_complete_imports_no_panic_empty_specifier --skip=shared_library_tests::macos_shared_libraries --skip=watcher --skip=node_unit_tests::_fs_watch_test --skip=js_unit_tests::fs_events_test
error: no library targets found in package `denort`</pre>

gleam
<pre>thread 'tests::echo::echo_tuple' panicked at /private/tmp/nix-build-gleam-1.11.1.drv-0/gleam-1.11.1-vendor/insta-1.41.1/src/runtime.rs:721:13:
snapshot assertion for 'echo_tuple' failed in line 186. Result does not match previous snapshot in allow-duplicates block.

failures:
    tests::echo::echo_bitarray
    tests::echo::echo_bool
    tests::echo::echo_custom_type
    tests::echo::echo_float
    tests::echo::echo_function
    tests::echo::echo_importing_module_named_inspect
    tests::echo::echo_int
    tests::echo::echo_list
    tests::echo::echo_nil
    tests::echo::echo_string
    tests::echo::echo_tuple

test result: FAILED. 1 passed; 11 failed; 0 ignored; 0 measured; 1 filtered out; finished in 15.13s

error: test failed, to rerun pass `-p test-output --lib`</pre>

---

Error logs: `aarch64-darwin`

denort
<pre>   Compiling deno_snapshots v0.22.0 (/private/tmp/nix-build-denort-2.3.6.drv-0/source/cli/snapshot)
   Compiling deno_npm_cache v0.26.0 (/private/tmp/nix-build-denort-2.3.6.drv-0/source/resolvers/npm_cache)
   Compiling env_filter v0.1.3
   Compiling deno_lib v0.25.0 (/private/tmp/nix-build-denort-2.3.6.drv-0/source/cli/lib)
   Compiling humantime v2.1.0
   Compiling env_logger v0.11.6
   Compiling deno_npm_installer v0.2.0 (/private/tmp/nix-build-denort-2.3.6.drv-0/source/resolvers/npm_installer)
   Compiling denort v2.3.6 (/private/tmp/nix-build-denort-2.3.6.drv-0/source/cli/rt)
   Compiling libsui v0.10.0
    Finished `release` profile [optimized + debuginfo] target(s) in 26m 29s
/private/tmp/nix-build-denort-2.3.6.drv-0/source
Executing cargoInstallPostBuildHook
Finished cargoInstallPostBuildHook
Finished cargoBuildHook
buildPhase completed in 29 minutes 35 seconds
Running phase: checkPhase
Executing cargoCheckHook
/private/tmp/nix-build-denort-2.3.6.drv-0/source/cli/rt /private/tmp/nix-build-denort-2.3.6.drv-0/source
cargoCheckHook flags: -j 5 --profile release --target aarch64-apple-darwin --offline --test integration_tests --lib -- --skip=check::ts_no_recheck_on_redirect --skip=js_unit_tests::quic_test --skip=js_unit_tests::net_test --skip=node_unit_tests::http_test --skip=node_unit_tests::http2_test --skip=node_unit_tests::net_test --skip=node_unit_tests::tls_test --skip=npm::lock_file_lock_write --skip=js_unit_tests::webgpu_test --skip=js_unit_tests::jupyter_test --skip=specs::permission::proc_self_fd --skip=init::init_subcommand_serve --skip=serve::deno_serve_parallel --skip=js_unit_tests::stat_test --skip=repl::pty_complete_imports_no_panic_empty_specifier --skip=shared_library_tests::macos_shared_libraries --skip=watcher --skip=node_unit_tests::_fs_watch_test --skip=js_unit_tests::fs_events_test
error: no library targets found in package `denort`</pre>
