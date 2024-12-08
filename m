From: "NovaViper" <NovaViper@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] rio: 0.1.17 -> 0.2.3
Date: Sun, 08 Dec 2024 06:12:58 +0000
Message-ID: <359621.c2525439422@nixpkgs.nixlore.dev>
In-Reply-To: <359621@nixpkgs.nixlore.dev>
References: <359621@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/359621#issuecomment-2525439422
X-GitHub-Login: NovaViper
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Just tried it with my flake and also experienced the same error 129 failure. Though unlike @TornaxO7 noted, I didn't have steadily increasing memory usage, it stayed consistent
```
rio> test context::grid::test::test_single_context_respecting_margin_and_no_quad_creation ... ok
error: builder for '/nix/store/rgj7x2d45zy5hf44nm3rkga1byhrri15-rio-0.2.2.drv' failed with exit code 129;
       last 25 log lines:
       > test event_loop_proxy_send ... ok
       > test window_builder_sync ... ok
       > test window_sync ... ok
       >
       > test result: ok. 4 passed; 0 failed; 0 ignored; 0 measured; 0 filtered out; finished in 0.00s
       >
       >      Running unittests src/main.rs (target/x86_64-unknown-linux-gnu/release/deps/rio-a84fdce5a2408e08)
       >
       > running 47 tests
       > test bindings::tests::binding_matches_different_action ... ok
       > test bindings::tests::binding_matches_identical_mode ... ok
       > test bindings::tests::binding_matches_mode_notmode ... ok
       > test bindings::tests::binding_matches_itself ... ok
       > test bindings::tests::binding_matches_modes ... ok
       > test bindings::tests::binding_matches_notmodes ... ok
       > test bindings::tests::binding_matches_partial_intersection ... ok
       > test bindings::tests::binding_mismatches_notmode ... ok
       > test bindings::tests::binding_mismatches_unrelated ... ok
       > test bindings::tests::binding_trigger_modes ... ok
       > test bindings::tests::binding_trigger_notmodes ... ok
       > test bindings::tests::binding_with_mode_matches_empty_mode ... ok
       > test bindings::tests::binding_without_mode_matches_any_mode ... ok
       > test bindings::tests::bindings_overwrite ... ok
       > test bindings::tests::mods_binding_requires_strict_match ... ok
       > test context::grid::test::test_single_context_respecting_margin_and_no_quad_creation ... ok
       For full logs, run 'nix log /nix/store/rgj7x2d45zy5hf44nm3rkga1byhrri15-rio-0.2.2.drv'.
error: 1 dependencies of derivation '/nix/store/3qbkhb7xpl9b8rjszlrjc4v24v4qhbi2-home-manager-path.drv' failed to build
error: 1 dependencies of derivation '/nix/store/q5lpfpr8snml2jlq8dfbx1d9hvqi775f-home-manager-generation.drv' failed to build
error: 1 dependencies of derivation '/nix/store/a4vb54ydh5ghb6ph03qrjmlfh35hfh26-user-environment.drv' failed to build
error: 1 dependencies of derivation '/nix/store/rz6yfmz1dp9977f5sk56l78mpfkdh6fq-etc.drv' failed to build
error: 1 dependencies of derivation '/nix/store/fddagg7jp7r4601h0si4mpkvq49ws6rm-nixos-system-yoganova-25.05.20241205.d0797a0.drv' failed to build
┏━ 1 Errors:
┃ error: builder for '/nix/store/rgj7x2d45zy5hf44nm3rkga1byhrri15-rio-0.2.2.drv' failed with exit code…
┃        last 25 log lines:
┃        > test event_loop_proxy_send ... ok
┃        > test window_builder_sync ... ok
┃        > test window_sync ... ok
┃        >
┃        > test result: ok. 4 passed; 0 failed; 0 ignored; 0 measured; 0 filtered out; finished in 0.0…
┃        >
┃        >      Running unittests src/main.rs (target/x86_64-unknown-linux-gnu/release/deps/rio-a84fdc…
┃        >
┃        > running 47 tests
┃        > test bindings::tests::binding_matches_different_action ... ok
┃        > test bindings::tests::binding_matches_identical_mode ... ok
┃        > test bindings::tests::binding_matches_mode_notmode ... ok
┃        > test bindings::tests::binding_matches_itself ... ok
┃        > test bindings::tests::binding_matches_modes ... ok
┃        > test bindings::tests::binding_matches_notmodes ... ok
┃        > test bindings::tests::binding_matches_partial_intersection ... ok
┃        > test bindings::tests::binding_mismatches_notmode ... ok
┃        > test bindings::tests::binding_mismatches_unrelated ... ok
┃        > test bindings::tests::binding_trigger_modes ... ok
┃        > test bindings::tests::binding_trigger_notmodes ... ok
┃        > test bindings::tests::binding_with_mode_matches_empty_mode ... ok
┃        > test bindings::tests::binding_without_mode_matches_any_mode ... ok
┃        > test bindings::tests::bindings_overwrite ... ok
┃        > test bindings::tests::mods_binding_requires_strict_match ... ok
┃        > test context::grid::test::test_single_context_respecting_margin_and_no_quad_creation ... ok
┃        For full logs, run 'nix log /nix/store/rgj7x2d45zy5hf44nm3rkga1byhrri15-rio-0.2.2.drv'.
┣━ Dependency Graph:
┃                ┌─ ⏸ hm_fontconfigconf.d10hmfonts.conf waiting for 1 ⚠
┃             ┌─ ⏸ home-manager-files
┃          ┌─ ⏸ home-manager-generation
┃       ┌─ ⏸ unit-home-manager-novaviper.service
┃    ┌─ ⏸ system-units
┃    │     ┌─ ⚠ rio-0.2.2 failed with exit code 129 after ⏱ 12m14s in checkPhase
┃    │  ┌─ ⏸ home-manager-path
┃    ├─ ⏸ user-environment
┃ ┌─ ⏸ etc
┃ ⏸ nixos-system-yoganova-25.05.20241205.d0797a0
┣━━━ Builds
┗━ ∑ ⏵ 0 │ ✔ 0 │ ⏸ 9 │ ⚠ Exited after 1 build failures at 00:08:03 after 13m18s
Error:
   0: Command exited with status Exited(1)

Location:
   src/commands.rs:151
```

Build log
[build-fail.txt](https://github.com/user-attachments/files/18050938/build-fail.txt)

Nix info:
```
❯ nix-info -m
 - system: `"x86_64-linux"`
 - host os: `Linux 6.12.1, NixOS, 25.05 (Warbler), 25.05.20241205.d0797a0`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.25.2`
 - nixpkgs: `/nix/store/nr5nl3zwzl02x3rnikjbry3s5xy7bm1d-source`
```
