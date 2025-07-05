From: "bryango" <bryango@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Build failure: zed-editor
Date: Sat, 05 Jul 2025 09:42:35 +0000
Message-ID: <422673@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/422673
X-GitHub-Login: bryango
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Nixpkgs version

- Unstable (25.11)

### Steps to reproduce

Currently failing on **aarch64-darwin** only, see: https://hydra.nixos.org/eval/1816656?filter=zed-editor

### Can Hydra reproduce this build failure?

Yes, Hydra can reproduce this build failure.

### Link to Hydra build job

https://hydra.nixos.org/build/301728237

### Relevant log output

```console
running 26 tests
test zed::open_listener::tests::test_open_workspace_with_directory ... FAILED(B
test zed::open_listener::tests::test_parse_ssh_url ... ok(B
test zed::tests::test_action_namespaces ... ok(B
test zed::tests::test_actions_build_with_empty_input ... ok(B
test zed::open_listener::tests::test_open_workspace_with_nonexistent_files ... ok(B
test zed::tests::test_base_keymap ... ok(B
test zed::tests::test_bundled_settings_and_themes ... ok(B
test zed::tests::test_disabled_keymap_binding ... ok(B
test zed::tests::test_generate_keymap_json_schema_for_registered_actions ... ok(B
test zed::tests::test_navigation ... ok(B
test zed::tests::test_new_empty_workspace ... ok(B
test zed::tests::test_open_add_new ... ok(B
test zed::tests::test_open_and_save_new_file ... ok(B
test zed::tests::test_open_entry ... ok(B
test zed::tests::test_open_file_in_many_spaces ... ok(B
test zed::tests::test_open_non_existing_file ... ok(B
test zed::tests::test_open_paths ... ok(B
test zed::tests::test_open_paths_action ... ok(B
test zed::tests::test_opening_excluded_paths ... ok(B
test zed::tests::test_opening_project_settings_when_excluded ... ok(B
test zed::tests::test_pane_actions ... ok(B
test zed::tests::test_reopening_closed_items ... ok(B
test zed::tests::test_save_conflicting_item ... ok(B
test zed::tests::test_setting_language_when_saving_as_single_file_worktree ... ok(B
test zed::tests::test_window_edit_state_restoring_disabled ... ok(B
test zed::tests::test_bundled_languages ... ok(B

failures:

---- zed::open_listener::tests::test_open_workspace_with_directory stdout ----
[2025-07-04T08:42:33Z ERROR client] Os { code: 2, kind: NotFound, message: "No such file or directory" }

thread 'zed::open_listener::tests::test_open_workspace_with_directory' panicked at crates/sqlez/src/thread_safe_connection.rs:195:17:
Initialize query failed to execute: PRAGMA foreign_keys = TRUE;
note: run with `RUST_BACKTRACE=1` environment variable to display a backtrace


failures:
    zed::open_listener::tests::test_open_workspace_with_directory

test result: FAILED(B. 25 passed; 1 failed; 0 ignored; 0 measured; 1 filtered out; finished in 1.20s

error: test failed, to rerun pass `--lib`
```

### Additional context

It takes more than an hour to build this package! I would suggest putting
```
cargoTestFlags = [ "--no-fail-fast" ];
```
in the package definition so that it's easier to tally all test failures for debugging. Alternatively, we can move the tests into a separate derivation, but I don't know how to do this properly. Currently, if one test fails, we simply throw away 1h+ of compute 😢 Also, `checkpointBuild` (https://github.com/NixOS/nixpkgs/blob/master/doc/build-helpers/special/checkpoint-build.section.md) might be useful for us to cache the intermediate build artifacts. 

### System metadata

 - system: `"aarch64-darwin"`
 - host os: `Darwin 24.5.0, macOS 15.5`
 - multi-user?: `yes`
 - sandbox: `no`
 - version: `nix-env (Nix) 2.28.3`
 - nixpkgs: c860cf0b3a0829f0f6cf344ca8de83a2bbfab428

### Notify maintainers

@GaetanLepage @niklaskorz

---

**Note for maintainers:** Please tag this issue in your pull request description. (i.e. `Resolves #ISSUE`.)


### I assert that this issue is relevant for Nixpkgs

- [x] I assert that this is a bug and not a support request.
- [x] I assert that this is not a [duplicate of an existing issue](https://github.com/NixOS/nixpkgs/issues?q=is%3Aopen+is%3Aissue+label%3A%220.kind%3A+build+failure%22). 
- [x] I assert that I have read the [NixOS Code of Conduct](https://github.com/NixOS/.github/blob/master/CODE_OF_CONDUCT.md) and agree to abide by it.

### Is this issue important to you?

Add a :+1: [reaction] to [issues you find important].

[reaction]: https://github.blog/2016-03-10-add-reactions-to-pull-requests-issues-and-comments/
[issues you find important]: https://github.com/NixOS/nixpkgs/issues?q=is%3Aissue+is%3Aopen+sort%3Areactions-%2B1-desc

---
GitHub: https://github.com/NixOS/nixpkgs/issues/422673
