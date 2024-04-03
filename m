From: "GaetanLepage" <GaetanLepage@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] zed-editor: init at 0.129.1
Date: Wed, 03 Apr 2024 22:03:32 +0000
Message-ID: <284010.c2035680397@nixpkgs.nixlore.dev>
In-Reply-To: <284010@nixpkgs.nixlore.dev>
References: <284010@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/284010#issuecomment-2035680397
X-GitHub-Login: GaetanLepage
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> @GaetanLepage did `nix-update` "helpfully" eat my suggested changes or did you just not get to applying them yet?

No, I just didn't have done it yet.

I did include both changes now (fontconfig + desktop file).
However it still does not build:
```
...
   Compiling activity_indicator v0.1.0 (/build/source/crates/activity_indicator)
   Compiling quick_action_bar v0.1.0 (/build/source/crates/quick_action_bar)
   Compiling welcome v0.1.0 (/build/source/crates/welcome)
    Finished release [optimized + debuginfo] target(s) in 5m 56s
     Running unittests src/main.rs (target/x86_64-unknown-linux-gnu/release/deps/Zed-9da96fb920105d52)

running 4 tests
error: test failed, to rerun pass `--bin Zed`

Caused by:
  process didn't exit successfully: `/build/source/target/x86_64-unknown-linux-gnu/release/deps/Zed-9da96fb920105d52 --test-threads=48 --skip=test_base_keymap --skip=test_bundled_settings_and_themes --skip=test_disabled_keymap_binding --skip=test_navigation --skip=test_new_empty_workspace --skip=test_open_and_save_new_file --skip=test_open_entry --skip=test_opening_excluded_paths --skip=test_open_paths --skip=test_open_paths_action --skip=test_pane_actions --skip=test_reopening_closed_items --skip=test_save_conflicting_item --skip=test_setting_language_when_saving_as_single_file_worktree --skip=test_window_edit_state` (signal: 11, SIGSEGV: invalid memory reference)
```
