From: "4evy" <4evy@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] ruff: 0.9.1 -> 0.9.2
Date: Fri, 17 Jan 2025 20:15:17 +0000
Message-ID: <374335.c2599120743@nixpkgs.nixlore.dev>
In-Reply-To: <374335@nixpkgs.nixlore.dev>
References: <374335@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/374335#issuecomment-2599120743
X-GitHub-Login: 4evy
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I'm getting error trying to build ruff on `aarch64-darwin`:

```console
$ nix build github:NixOS/nixpkgs/2599327bc48f151f3c725a4a92902561af98da73#ruff

test result: ok. 0 passed; 0 failed; 0 ignored; 0 measured; 4 filtered out; finished in 0.00s

     Running unittests src/lib.rs (target/aarch64-apple-darwin/debug/deps/ruff_annotate_snippets-b3a6163140783f37)

running 0 tests

test result: ok. 0 passed; 0 failed; 0 ignored; 0 measured; 0 filtered out; finished in 0.00s

     Running tests/examples.rs (target/aarch64-apple-darwin/debug/deps/examples-3fcb7328bd21c94f)

running 0 tests

test result: ok. 0 passed; 0 failed; 0 ignored; 0 measured; 4 filtered out; finished in 0.00s

     Running tests/fixtures/main.rs (target/aarch64-apple-darwin/debug/deps/fixtures-e8e11b634bb8a8d8)
error: unexpected argument '--skip=added_package' found

Usage: fixtures-e8e11b634bb8a8d8 [OPTIONS] [FILTER]

For more information, try '--help'.
error: test failed, to rerun pass `-p ruff_annotate_snippets --test fixtures`

Caused by:
  process didn't exit successfully: `/private/tmp/nix-build-ruff-0.9.2.drv-0/source/target/aarch64-apple-darwin/debug/deps/fixtures-e8e11b634bb8a8d8 --test-threads=8 -- --test-threads=8 --skip=added_package --skip=add_search_path --skip=changed_file --skip=changed_versions_file --skip=deleted_file --skip=directory_deleted --skip=directory_moved_to_trash --skip=directory_moved_to_workspace --skip=directory_renamed --skip=hard_links_in_workspace --skip=hard_links_to_target_outside_workspace --skip=move_file_to_trash --skip=move_file_to_workspace --skip=nested_packages_delete_root --skip=new_file --skip=new_ignored_file --skip=removed_package --skip=rename_file --skip=search_path '--skip=unix::changed_metadata' '--skip=unix::symlinked_module_search_path' '--skip=unix::symlink_inside_workspace'` (exit status: 2)
```
