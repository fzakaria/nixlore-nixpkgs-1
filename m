From: "tie" <tie@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] nodejs: fix sandboxed build on darwin
Date: Mon, 03 Jun 2024 16:35:15 +0000
Message-ID: <262124.c2145658619@nixpkgs.nixlore.dev>
In-Reply-To: <262124@nixpkgs.nixlore.dev>
References: <262124@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/262124#issuecomment-2145658619
X-GitHub-Login: tie
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Edit: I have no idea why fs watch tests fail under sandbox (or rather I don’t currently have enough time to debug this issue properly). I’ve added them to the list of skipped tests for now.

---

TODO: `test-ci-js` reaches open files limit on macOS for some reason, seems to be related to fs watch tests.

Last lines
```
not ok 3911 parallel/test-watch-mode-files_watcher
  ---
  duration_ms: 360085.73700
  severity: fail
  exitcode: -15
  stack: |-
    timeout
    TAP version 13
    # Subtest: watch mode file watcher
        # Subtest: should watch changed files
        not ok 1 - should watch changed files
          ---
          duration_ms: 3.795208
          location: 'file:///private/tmp/nix-build-nodejs-20.12.2.drv-1/node-v20.12.2/test/parallel/test-watch-mode-files_watcher.mjs:46:3'
          failureType: 'uncaughtException'
          error: 'EMFILE: too many open files, watch'
          code: 'EMFILE'
          stack: |-
            FSWatcher._handle.onchange (node:internal/fs/watchers:207:21)
          ...
        # Subtest: should debounce changes
        not ok 2 - should debounce changes
          ---
          duration_ms: 2.563541
          location: 'file:///private/tmp/nix-build-nodejs-20.12.2.drv-1/node-v20.12.2/test/parallel/test-watch-mode-files_watcher.mjs:54:3'
          failureType: 'uncaughtException'
          error: 'EMFILE: too many open files, watch'
          code: 'EMFILE'
          stack: |-
            FSWatcher._handle.onchange (node:internal/fs/watchers:207:21)
          ...
        # Subtest: should ignore files in watched directory if they are not filtered
        not ok 3 - should ignore files in watched directory if they are not filtered
          ---
          duration_ms: 1.228875
          location: 'file:///private/tmp/nix-build-nodejs-20.12.2.drv-1/node-v20.12.2/test/parallel/test-watch-mode-files_watcher.mjs:73:3'
          failureType: 'uncaughtException'
          error: 'EMFILE: too many open files, watch'
          code: 'EMFILE'
          stack: |-
            FSWatcher._handle.onchange (node:internal/fs/watchers:207:21)
          ...
        # Subtest: should allow clearing filters
        not ok 4 - should allow clearing filters
          ---
          duration_ms: 1.007208
          location: 'file:///private/tmp/nix-build-nodejs-20.12.2.drv-1/node-v20.12.2/test/parallel/test-watch-mode-files_watcher.mjs:82:3'
          failureType: 'uncaughtException'
          error: 'EMFILE: too many open files, watch'
          code: 'EMFILE'
          stack: |-
            FSWatcher._handle.onchange (node:internal/fs/watchers:207:21)
          ...
        # Subtest: should watch all files in watched path when in "all" mode
        not ok 5 - should watch all files in watched path when in "all" mode
          ---
          duration_ms: 0.661666
          location: 'file:///private/tmp/nix-build-nodejs-20.12.2.drv-1/node-v20.12.2/test/parallel/test-watch-mode-files_watcher.mjs:98:3'
          failureType: 'uncaughtException'
          error: 'EMFILE: too many open files, watch'
          code: 'EMFILE'
          stack: |-
            FSWatcher._handle.onchange (node:internal/fs/watchers:207:21)
          ...
        # Subtest: should ruse existing watcher if it exists
        ok 6 - should ruse existing watcher if it exists
          ---
          duration_ms: 0.569667
          ...
        # Subtest: should ruse existing watcher of a parent directory
        ok 7 - should ruse existing watcher of a parent directory
          ---
          duration_ms: 0.205458
          ...
        # Subtest: should remove existing watcher if adding a parent directory watcher
        ok 8 - should remove existing watcher if adding a parent directory watcher
          ---
          duration_ms: 0.567292
          ...
        # Subtest: should clear all watchers when calling clear
        ok 9 - should clear all watchers when calling clear
          ---
          duration_ms: 0.549
          ...
        # Subtest: should watch files from subprocess IPC events
        not ok 10 - should watch files from subprocess IPC events
          ---
          duration_ms: 36.674916
          location: 'file:///private/tmp/nix-build-nodejs-20.12.2.drv-1/node-v20.12.2/test/parallel/test-watch-mode-files_watcher.mjs:151:3'
          failureType: 'uncaughtException'
          error: 'EMFILE: too many open files, watch'
          code: 'EMFILE'
          stack: |-
            FSWatcher._handle.onchange (node:internal/fs/watchers:207:21)
          ...
  ...

Failed tests:
out/Release/node /private/tmp/nix-build-nodejs-20.12.2.drv-1/node-v20.12.2/test/parallel/test-fs-promises-watch.js
out/Release/node /private/tmp/nix-build-nodejs-20.12.2.drv-1/node-v20.12.2/test/parallel/test-fs-watch-encoding.js
out/Release/node /private/tmp/nix-build-nodejs-20.12.2.drv-1/node-v20.12.2/test/parallel/test-fs-watch.js
out/Release/node /private/tmp/nix-build-nodejs-20.12.2.drv-1/node-v20.12.2/test/parallel/test-fs-watch-recursive-add-file.js
out/Release/node /private/tmp/nix-build-nodejs-20.12.2.drv-1/node-v20.12.2/test/parallel/test-fs-watch-recursive-add-file-to-new-folder.js
out/Release/node /private/tmp/nix-build-nodejs-20.12.2.drv-1/node-v20.12.2/test/parallel/test-fs-watch-recursive-add-file-with-url.js
out/Release/node /private/tmp/nix-build-nodejs-20.12.2.drv-1/node-v20.12.2/test/parallel/test-fs-watch-recursive-add-folder.js
out/Release/node /private/tmp/nix-build-nodejs-20.12.2.drv-1/node-v20.12.2/test/parallel/test-fs-watch-recursive-assert-leaks.js
out/Release/node /private/tmp/nix-build-nodejs-20.12.2.drv-1/node-v20.12.2/test/parallel/test-fs-watch-recursive-add-file-to-existing-subfolder.js
out/Release/node /private/tmp/nix-build-nodejs-20.12.2.drv-1/node-v20.12.2/test/parallel/test-fs-watch-recursive-promise.js
out/Release/node /private/tmp/nix-build-nodejs-20.12.2.drv-1/node-v20.12.2/test/parallel/test-fs-watch-recursive-symlink.js
out/Release/node /private/tmp/nix-build-nodejs-20.12.2.drv-1/node-v20.12.2/test/parallel/test-fs-watch-recursive-sync-write.js
out/Release/node /private/tmp/nix-build-nodejs-20.12.2.drv-1/node-v20.12.2/test/parallel/test-fs-watch-recursive-update-file.js
out/Release/node /private/tmp/nix-build-nodejs-20.12.2.drv-1/node-v20.12.2/test/parallel/test-fs-watchfile.js
out/Release/node /private/tmp/nix-build-nodejs-20.12.2.drv-1/node-v20.12.2/test/parallel/test-macos-app-sandbox.js
out/Release/node /private/tmp/nix-build-nodejs-20.12.2.drv-1/node-v20.12.2/test/parallel/test-os.js
out/Release/node /private/tmp/nix-build-nodejs-20.12.2.drv-1/node-v20.12.2/test/parallel/test-os-process-priority.js
out/Release/node --expose-internals /private/tmp/nix-build-nodejs-20.12.2.drv-1/node-v20.12.2/test/parallel/test-runner-watch-mode.mjs
out/Release/node /private/tmp/nix-build-nodejs-20.12.2.drv-1/node-v20.12.2/test/parallel/test-runner-run.mjs
out/Release/node /private/tmp/nix-build-nodejs-20.12.2.drv-1/node-v20.12.2/test/pummel/test-fs-watch-non-recursive.js
out/Release/node /private/tmp/nix-build-nodejs-20.12.2.drv-1/node-v20.12.2/test/sequential/test-fs-watch.js
out/Release/node --expose-internals /private/tmp/nix-build-nodejs-20.12.2.drv-1/node-v20.12.2/test/parallel/test-watch-mode-files_watcher.mjs
make: *** [Makefile:550: test-ci-js] Error 1
```
[Full log download](https://github.com/user-attachments/files/15536919/log.txt)
```
$ sysctl kern.maxfiles kern.maxfilesperproc
kern.maxfiles: 122880
kern.maxfilesperproc: 61440
```
ulimit in preUnpack
```
$ ulimit -H -a
core file size              (blocks, -c) unlimited
data seg size               (kbytes, -d) unlimited
file size                   (blocks, -f) unlimited
max locked memory           (kbytes, -l) unlimited
max memory size             (kbytes, -m) unlimited
open files                          (-n) unlimited
pipe size                (512 bytes, -p) 1
stack size                  (kbytes, -s) 65520
cpu time                   (seconds, -t) unlimited
max user processes                  (-u) 4000
virtual memory              (kbytes, -v) unlimited

$ ulimit -S -a
core file size              (blocks, -c) 0
data seg size               (kbytes, -d) unlimited
file size                   (blocks, -f) unlimited
max locked memory           (kbytes, -l) unlimited
max memory size             (kbytes, -m) unlimited
open files                          (-n) 1048576
pipe size                (512 bytes, -p) 1
stack size                  (kbytes, -s) 8176
cpu time                   (seconds, -t) unlimited
max user processes                  (-u) 2666
virtual memory              (kbytes, -v) unlimited
```
cc @aduh95 (#313982)
