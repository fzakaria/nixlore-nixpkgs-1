From: "baloo" <baloo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] pkgsStatic.ruff: fixup tests
Date: Sat, 30 Nov 2024 08:11:13 +0000
Message-ID: <360334.c2508881388@nixpkgs.nixlore.dev>
In-Reply-To: <360334@nixpkgs.nixlore.dev>
References: <360334@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/360334#issuecomment-2508881388
X-GitHub-Login: baloo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This fixes the immediate issue, but I get other build failures on a machine with a lot of cores because that triggers too many open files errors due to concurrency:
```
test hard_links_to_target_outside_workspace ... ignored, inotify doesn't support observing ch>
test changed_versions_file ... FAILED
test deleted_file ... FAILED
test add_search_path ... FAILED
test directory_moved_to_workspace ... FAILED
test directory_renamed ... FAILED
test changed_file ... FAILED
test move_file_to_trash ... FAILED
test new_file ... FAILED
test move_file_to_workspace ... FAILED
test nested_packages_delete_root ... FAILED
test remove_search_path ... FAILED
test directory_moved_to_trash ... FAILED
test hard_links_in_workspace ... FAILED
test unix::symlinked_module_search_path ... FAILED
test new_ignored_file ... FAILED
test unix::changed_metadata ... FAILED
test rename_file ... FAILED
test search_path ... FAILED
test unix::symlink_target_outside_watched_paths ... FAILED
test unix::symlink_inside_workspace ... FAILED
test removed_package ... FAILED
test directory_deleted ... FAILED
test added_package ... FAILED

failures:

---- changed_versions_file stdout ----
Error: Failed to create directory watcher

Caused by:
    Too many open files (os error 24)

---- deleted_file stdout ----
Error: Failed to create directory watcher

Caused by:
    Too many open files (os error 24)
```

I was not able to try this build on a machine with a lower amount of cores.
