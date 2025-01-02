From: "farnoy" <farnoy@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] jujutsu: 0.24.0 -> 0.25.0
Date: Thu, 02 Jan 2025 14:35:29 +0000
Message-ID: <370160.c2567869410@nixpkgs.nixlore.dev>
In-Reply-To: <370160@nixpkgs.nixlore.dev>
References: <370160@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/370160#issuecomment-2567869410
X-GitHub-Login: farnoy
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

lazyjj doesn't build with this version, I guess the default templates changed and snapshot tests need to be updated:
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
       >     0       │-"Commit ID: [COMMIT_ID]\nChange ID: [Change ID]\nAuthor: lazyjj <lazyjj@example.com> (([DATE_TIME]))\nCommitter: lazyjj <lazyjj@example.com> (([DATE_TIME]))\n\n    (no description set)\n\nAdded regular file README:\n        1: AAA"
       >           0 │+"Commit ID: [COMMIT_ID]\nChange ID: [Change ID]\nAuthor   : lazyjj <lazyjj@example.com> (([DATE_TIME]))\nCommitter: lazyjj <lazyjj@example.com> (([DATE_TIME]))\n\n    (no description set)\n\nAdded regular file README:\n        1: AAA"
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
       > test result: FAILED. 20 passed; 3 failed; 0 ignored; 0 measured; 0 filtered out; finished in 0.07s
       >
       > error: test failed, to rerun pass `--bin lazyjj`
       For full logs, run 'nix log /nix/store/5s58rwnlggjiy89ynba5vjkmc57ldr8h-lazyjj-0.4.2.drv'.
error: 1 dependencies of derivation '/nix/store/miv7n9s7nywmw0lq7f4v9vw0m736lb6y-review-shell.drv' failed to build
```
## `nixpkgs-review` result

Generated using [`nixpkgs-review`](https://github.com/Mic92/nixpkgs-review).

Command: `nixpkgs-review pr 370160`

---
### `x86_64-linux`

  :x: 1 package failed to build:

- lazyjj

  :white_check_mark: 1 package built:

- jujutsu
