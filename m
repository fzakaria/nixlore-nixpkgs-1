From: "natsukium" <natsukium@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] ruff: skip some failing tests on darwin
Date: Sat, 18 Jan 2025 05:04:14 +0000
Message-ID: <374697.c2599533897@nixpkgs.nixlore.dev>
In-Reply-To: <374697@nixpkgs.nixlore.dev>
References: <374697@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/374697#issuecomment-2599533897
X-GitHub-Login: natsukium
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I'm not sure why this option is unexpected.

```
ruff-aarch64-darwin>      Running tests/fixtures/main.rs (target/aarch64-apple-darwin/debug/deps/fixtures-e8e11b634bb8a8d8)
ruff-aarch64-darwin> error: unexpected argument '--skip=added_package' found
ruff-aarch64-darwin> 
ruff-aarch64-darwin> Usage: fixtures-e8e11b634bb8a8d8 [OPTIONS] [FILTER]
ruff-aarch64-darwin> 
ruff-aarch64-darwin> For more information, try '--help'.
ruff-aarch64-darwin> error: test failed, to rerun pass `-p ruff_annotate_snippets --test fixtures`
ruff-aarch64-darwin> 
ruff-aarch64-darwin> Caused by:
ruff-aarch64-darwin>   process didn't exit successfully: `/private/tmp/nix-build-ruff-0.9.2.drv-0/source/target/aarch64-apple-darwin/debug/deps/fixtures-e8e11b634bb8a8d8 --test-threads=8 -- --test-threads=8 --skip=added_package --skip=add_search_path --skip=changed_file --skip=changed_versions_file --skip=deleted_file --skip=directory_deleted --skip=directory_moved_to_project --skip=directory_moved_to_trash --skip=directory_moved_to_workspace --skip=directory_renamed --skip=hard_links_in_project --skip=hard_links_in_workspace --skip=hard_links_to_target_outside_project --skip=hard_links_to_target_outside_workspace --skip=move_file_to_project --skip=move_file_to_trash --skip=move_file_to_workspace --skip=nested_packages_delete_root --skip=nested_projects_delete_root --skip=new_file --skip=new_ignored_file --skip=removed_package --skip=rename_file --skip=search_path '--skip=unix::changed_metadata' '--skip=unix::symlink_inside_project' '--skip=unix::symlink_inside_workspace' '--skip=unix::symlinked_module_search_path'` (exit status: 2)
```
