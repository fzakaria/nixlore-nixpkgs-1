From: "KiaraGrouwstra" <KiaraGrouwstra@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] ZLUDA: init at 3
Date: Tue, 27 Feb 2024 22:36:34 +0000
Message-ID: <288644.c1967788768@nixpkgs.nixlore.dev>
In-Reply-To: <288644@nixpkgs.nixlore.dev>
References: <288644@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/288644#issuecomment-1967788768
X-GitHub-Login: KiaraGrouwstra
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

this now gets me:

```
nix run nixpkgs#nixpkgs-review -- pr 288644
$ git -c fetch.prune=false fetch --no-tags --force https://github.com/NixOS/nixpkgs master:refs/nixpkgs-review/0 pull/288644/head:refs/nixpkgs-review/1
remote: Enumerating objects: 328, done.
remote: Counting objects: 100% (272/272), done.
remote: Compressing objects: 100% (102/102), done.
remote: Total 328 (delta 196), reused 217 (delta 164), pack-reused 56
Receiving objects: 100% (328/328), 396.56 KiB | 4.90 MiB/s, done.
Resolving deltas: 100% (205/205), completed with 73 local objects.
From https://github.com/NixOS/nixpkgs
   923c6a8b5ceb..3beaece283ae  master                -> refs/nixpkgs-review/0
 + 024196a54e42...fdea3dbc3756 refs/pull/288644/head -> refs/nixpkgs-review/1  (forced update)
$ git worktree add /home/kiara/.cache/nixpkgs-review/pr-288644/nixpkgs 3beaece283ae37b855f92ccc4f42e1e3ab40c8fd
Preparing worktree (detached HEAD 3beaece283ae)
Updating files: 100% (39716/39716), done.
HEAD is now at 3beaece283ae Merge pull request #288566 from Yarny0/foomatic-db-engine-update
$ git merge --no-commit --no-ff fdea3dbc375683b601529d09a29a3f8efc5ba2ad
Automatic merge went well; stopped before committing as requested
$ nix build --nix-path nixpkgs=/home/kiara/.cache/nixpkgs-review/pr-288644/nixpkgs nixpkgs-overlays=/tmp/tmpygwuk3cw --extra-experimental-features nix-command no-url-literals --no-link --keep-going --no-allow-import-from-derivation --option build-use-sandbox relaxed -f /home/kiara/.cache/nixpkgs-review/pr-288644/build.nix
[1/2/4 built, 23 copied (12558.1/12558.2 MiB), 1889.4 MiB DL] building zluda-3 (buildPhase): warning: build failed, waiting for other jobs[1/2/4 bui[1/2/4 built, 23 copied (12558.1/12558.2 MiB), 1889.4 MiB DL] building zluda-3 (buildPhase): warning: build failed, waiting for error: builder for '/nix/store/rwjpny287hyrfbzx9i8jv2shil7c6xm0-zluda-3.drv' failed with exit code 101;
       last 10 log lines:
       >    Compiling zluda v0.0.0 (/build/source/zluda)
       > error: failed to run custom build command for `zluda v0.0.0 (/build/source/zluda)`
       >
       > Caused by:
       >   process didn't exit successfully: `/build/source/target/release/build/zluda-80c9fbe76904c49f/build-script-build` (exit status: 101)
       >   --- stderr
       >   thread 'main' panicked at zluda/build.rs:4:29:
       >   called `Result::unwrap()` on an `Err` value: could not find repository from '/build/source/zluda'; class=Repository (6); code=NotFound (-3)
       >   note: run with `RUST_RACETRACK=1` environment variable to display a backtrace
       > warning: build failed, waiting for other jobs to finish...
       For full logs, run 'nix log /nix/store/rwjpny287hyrfbzx9i8jv2shil7c6xm0-zluda-3.drv'.
error: 1 dependencies of derivation '/nix/store/klsik0x8zl188p296anp9lxya11zsknx-review-shell.drv' failed to build

Link to currently reviewing PR:
https://github.com/NixOS/nixpkgs/pull/288644

1 package failed to build:
zluda
```
