From: "ryane" <ryane@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Build failure: lazyjj
Date: Sat, 04 Jan 2025 16:03:08 +0000
Message-ID: <370890@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/370890
X-GitHub-Login: ryane
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## Steps To Reproduce

Steps to reproduce the behavior:

1. build lazyjj (`nix run nixpkgs#lazyjj`)

## Build log

Build Log
```
error: builder for '/nix/store/5s58rwnlggjiy89ynba5vjkmc57ldr8h-lazyjj-0.4.2.drv' failed with exit code 101;
       last 25 log lines:
       > Snapshot: get_commit_show
       > Source: src/commander/log.rs:373
       > ────────────────────────────────────────────────────────────────────────────────
       > Expression: show
       > ────────────────────────────────────────────────────────────────────────────────
       > -old snapshot
       > +new results
       > ────────────┬───────────────────────────────────────────────────────────────────
       >     0       │-"Commit ID: [COMMIT_ID]\nChange ID: [Change ID]\nAuthor: lazyjj <lazyjj@example.com> (([DATE_TIME]))\nCommitter: lazyjj <lazyjj@example
.com> (([DATE_TIME]))\n\n    (no description set)\n\nAdded regular file README:\n        1: AAA"
       >           0 │+"Commit ID: [COMMIT_ID]\nChange ID: [Change ID]\nAuthor   : lazyjj <lazyjj@example.com> (([DATE_TIME]))\nCommitter: lazyjj <lazyjj@exam
ple.com> (([DATE_TIME]))\n\n    (no description set)\n\nAdded regular file README:\n        1: AAA"
       > ────────────┴───────────────────────────────────────────────────────────────────
       > To update snapshots run `cargo insta review`
       > Stopped on the first failure. Run `cargo insta test` to run all snapshots.
       > thread 'commander::log::tests::get_commit_show' panicked at /build/lazyjj-0.4.2-vendor.tar.gz/insta/src/runtime.rs:548:9:
       > snapshot assertion for 'get_commit_show' failed in line 373
       >
       >
       > failures:
       >     commander::bookmarks::tests::get_bookmark_show
       >     commander::files::tests::get_file_diff
       >     commander::log::tests::get_commit_show
       >
       > test result: FAILED. 20 passed; 3 failed; 0 ignored; 0 measured; 0 filtered out; finished in 0.16s
       >
       > error: test failed, to rerun pass `--bin lazyjj`
       For full logs, run 'nix log /nix/store/5s58rwnlggjiy89ynba5vjkmc57ldr8h-lazyjj-0.4.2.drv'.
```
## Additional context

## Metadata
```
❯ nix-shell -p nix-info --run "nix-info -m"
 - system: `"x86_64-linux"`
 - host os: `Linux 6.6.69, NixOS, 25.05 (Warbler), 25.05.20250102.6df2492`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.24.11`
 - nixpkgs: `/nix/store/apfqvr9kddcl6fscjvb92p4xdrqzcwk0-source`
```
## Notify maintainers

@colemickens

---

Note for maintainers: Please tag this issue in your PR.

---

Add a :+1: [reaction] to [issues you find important].

[reaction]: https://github.blog/2016-03-10-add-reactions-to-pull-requests-issues-and-comments/
[issues you find important]: https://github.com/NixOS/nixpkgs/issues?q=is%3Aissue+is%3Aopen+sort%3Areactions-%2B1-desc

---
GitHub: https://github.com/NixOS/nixpkgs/issues/370890
