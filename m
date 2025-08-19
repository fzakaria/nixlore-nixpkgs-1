From: "GaetanLepage" <GaetanLepage@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] anki: 25.02.5 -> 25.07.5
Date: Tue, 19 Aug 2025 21:37:35 +0000
Message-ID: <425219.c3202314375@nixpkgs.nixlore.dev>
In-Reply-To: <425219@nixpkgs.nixlore.dev>
References: <425219@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/425219#issuecomment-3202314375
X-GitHub-Login: GaetanLepage
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## `nixpkgs-review` result

Generated using [`nixpkgs-review`](https://github.com/Mic92/nixpkgs-review).

Command: `nixpkgs-review pr 425219`
Commit: `4e4245e0e69ead46d8246df1fff68a622fa719a9`

---
### `x86_64-linux`

  :white_check_mark: 8 packages built:

- anki
- anki-sync-server
- anki.doc
- anki.man
- ki
- ki.dist
- mnemosyne
- mnemosyne.dist

---
### `aarch64-linux`

  :x: 1 package failed to build:

- anki-sync-server

  :white_check_mark: 7 packages built:

- anki
- anki.doc
- anki.man
- ki
- ki.dist
- mnemosyne
- mnemosyne.dist

---
### `x86_64-darwin`

  :x: 1 package failed to build:

- anki-sync-server

---
### `aarch64-darwin`

  :x: 1 package failed to build:

- anki-sync-server

---

Error logs: `aarch64-linux`

anki-sync-server
<pre>test sync::http_client::io_monitor::test::fails_when_data_stops_moving ... ok
test sync::collection::tests::host_key ... ok

failures:

---- media::check::test::media_check stdout ----

thread 'media::check::test::media_check' panicked at rslib/src/media/check.rs:592:9:
assertion `left == right` failed
  left: MediaCheckOutput { unused: ["unused.jpg", "foo.jpg"], missing: ["ぱぱ.jpg"], missing_media_notes: [NoteId(1581236461568)], renamed: {"foo[.jpg": "foo.jpg"}, dirs: ["folder"], oversize: [], trash_count: 0, trash_bytes: 0, inlined_image_count: 0 }
 right: MediaCheckOutput { unused: ["unused.jpg"], missing: ["ぱぱ.jpg"], missing_media_notes: [NoteId(1581236461568)], renamed: {"foo[.jpg": "foo.jpg"}, dirs: ["folder"], oversize: [], trash_count: 0, trash_bytes: 0, inlined_image_count: 0 }
note: run with `RUST_BACKTRACE=1` environment variable to display a backtrace

failures:
    media::check::test::media_check

test result: FAILED. 304 passed; 1 failed; 0 ignored; 0 measured; 1 filtered out; finished in 1.60s

error: test failed, to rerun pass `-p anki --lib`</pre>

---

Error logs: `x86_64-darwin`

anki-sync-server
<pre>    sync::collection::tests::invalid_uploads_should_be_handled
    sync::collection::tests::meta
    sync::collection::tests::meta_redirect_is_handled
    sync::collection::tests::new_syncs_cancel_old_ones
    sync::collection::tests::sanity_check_should_roll_back_and_force_full_sync
    sync::collection::tests::string_grave_ids_are_handled
    sync::collection::tests::sync_errors_should_prompt_db_check
    sync::collection::tests::sync_roundtrip
    sync::http_client::io_monitor::test::delay_before_reply_fails
    sync::http_client::io_monitor::test::http_success
    sync::media::tests::begin_supports_get
    sync::media::tests::begin_supports_version_in_form
    sync::media::tests::legacy_session_key_works
    sync::media::tests::media_roundtrip
    sync::media::tests::parallel_requests
    sync::media::tests::sanity_check

test result: FAILED. 286 passed; 18 failed; 0 ignored; 0 measured; 1 filtered out; finished in 3.85s

error: test failed, to rerun pass `-p anki --lib`</pre>

---

Error logs: `aarch64-darwin`

anki-sync-server
<pre>    sync::collection::tests::invalid_uploads_should_be_handled
    sync::collection::tests::meta
    sync::collection::tests::meta_redirect_is_handled
    sync::collection::tests::new_syncs_cancel_old_ones
    sync::collection::tests::sanity_check_should_roll_back_and_force_full_sync
    sync::collection::tests::string_grave_ids_are_handled
    sync::collection::tests::sync_errors_should_prompt_db_check
    sync::collection::tests::sync_roundtrip
    sync::http_client::io_monitor::test::delay_before_reply_fails
    sync::http_client::io_monitor::test::http_success
    sync::media::tests::begin_supports_get
    sync::media::tests::begin_supports_version_in_form
    sync::media::tests::legacy_session_key_works
    sync::media::tests::media_roundtrip
    sync::media::tests::parallel_requests
    sync::media::tests::sanity_check

test result: FAILED. 286 passed; 18 failed; 0 ignored; 0 measured; 1 filtered out; finished in 2.12s

error: test failed, to rerun pass `-p anki --lib`</pre>
