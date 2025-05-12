From: "mdaniels5757" <mdaniels5757@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: =?utf-8?q?Re:_[PATCH_0/1]_dragonflydb:_0.1.0_=E2=86=92_1.30.0?=
Date: Mon, 12 May 2025 02:51:52 +0000
Message-ID: <405608.c2870573396@nixpkgs.nixlore.dev>
In-Reply-To: <405608@nixpkgs.nixlore.dev>
References: <405608@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/405608#issuecomment-2870573396
X-GitHub-Login: mdaniels5757
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Now there seem to be issues applying the patches, see the below log.

build log
```
$ nix build --file /nix/store/ynbhm7j6506vyc3wap3xcgpimch09893-nixpkgs-review-3.0.1/lib/python3.12/site-packages/nixpkgs_review/nix/review-shell.nix --nix-path 'nixpkgs=/home/m/.cache/nixpkgs-review/pr-405608/nixpkgs nixpkgs-overlays=/tmp/tmpzpn_mycn' --extra-experimental-features 'nix-command no-url-literals' --no-link --keep-going --no-allow-import-from-derivation --option build-use-sandbox relaxed --argstr local-system x86_64-linux --argstr nixpkgs-path /home/m/.cache/nixpkgs-review/pr-405608/nixpkgs --argstr nixpkgs-config-path /tmp/tmpdgkojj7w.nix --argstr attrs-path /home/m/.cache/nixpkgs-review/pr-405608/attrs.nix
error: builder for '/nix/store/sj1n5rai3b1jk1a7mc1m3zcrc0csmqv7-dragonflydb-1.30.0.drv' failed with exit code 1;
       last 25 log lines: [snip]
error: 1 dependencies of derivation '/nix/store/6c08iq6350yznh6bmfi81dxh7mjvns4z-review-shell.drv' failed to build

Link to currently reviewing PR:
https://github.com/NixOS/nixpkgs/pull/405608

--------- Report for 'x86_64-linux' ---------
1 package failed to build:
dragonflydb


$ /nix/store/675jb1s55193skcbj4pqlmd6jdrg8lxl-nix-2.24.14/bin/nix-shell --argstr local-system x86_64-linux --argstr nixpkgs-path /home/m/.cache/nixpkgs-review/pr-405608/nixpkgs --argstr nixpkgs-config-path /tmp/tmpdgkojj7w.nix --argstr attrs-path /home/m/.cache/nixpkgs-review/pr-405608/attrs.nix --nix-path 'nixpkgs=/home/m/.cache/nixpkgs-review/pr-405608/nixpkgs nixpkgs-overlays=/tmp/tmpzpn_mycn' /nix/store/ynbhm7j6506vyc3wap3xcgpimch09893-nixpkgs-review-3.0.1/lib/python3.12/site-packages/nixpkgs_review/nix/review-shell.nix

[nix-shell:~/.cache/nixpkgs-review/pr-405608]$ nix log /nix/store/sj1n5rai3b1jk1a7mc1m3zcrc0csmqv7-dragonflydb-1.30.0.drv
Running phase: unpackPhase
@nix { "action": "setPhase", "phase": "unpackPhase" }
unpacking source archive /nix/store/hqvmxdgmknd4hq0gyfw918s0561iv33z-source
source root is source
Running phase: patchPhase
@nix { "action": "setPhase", "phase": "patchPhase" }
patching file CMakeLists.txt
Hunk #1 succeeded at 35 with fuzz 2 (offset -4 lines).
Hunk #2 FAILED at 88.
Hunk #3 succeeded at 999 with fuzz 1 (offset -27 lines).
1 out of 3 hunks FAILED -- saving rejects to file CMakeLists.txt.rej
patching file src/base/commandlineflags.h
Hunk #1 succeeded at 58 with fuzz 2 (offset 1 line).
Hunk #2 FAILED at 127.
1 out of 2 hunks FAILED -- saving rejects to file src/base/commandlineflags.h.rej
can't find file to patch at input line 78
Perhaps you used the wrong -p or --strip option?
The text leading up to this was:
--------------------------
|diff --git a/src/base/mutex.h b/src/base/mutex.h
|index e82c597f..a58c1412 100644
|--- a/src/base/mutex.h
|+++ b/src/base/mutex.h
--------------------------
File to patch:
Skip this patch? [y]
Skipping patch.
1 out of 1 hunk ignored
patching file src/config.h.cmake.in
Hunk #1 succeeded at 19 with fuzz 2 (offset -15 lines).
can't find file to patch at input line 107
Perhaps you used the wrong -p or --strip option?
The text leading up to this was:
--------------------------
|diff --git a/src/glog/logging.h.in b/src/glog/logging.h.in
|index 95a573b1..54cd838f 100644
|--- a/src/glog/logging.h.in
|+++ b/src/glog/logging.h.in
--------------------------
File to patch:
Skip this patch? [y]
Skipping patch.
2 out of 2 hunks ignored
can't find file to patch at input line 137
Perhaps you used the wrong -p or --strip option?
The text leading up to this was:
--------------------------
Running phase: unpackPhase
@nix { "action": "setPhase", "phase": "unpackPhase" }
unpacking source archive /nix/store/hqvmxdgmknd4hq0gyfw918s0561iv33z-source
source root is source
Running phase: patchPhase
@nix { "action": "setPhase", "phase": "patchPhase" }
patching file CMakeLists.txt
Hunk #1 succeeded at 35 with fuzz 2 (offset -4 lines).
Hunk #2 FAILED at 88.
Hunk #3 succeeded at 999 with fuzz 1 (offset -27 lines).
1 out of 3 hunks FAILED -- saving rejects to file CMakeLists.txt.rej
patching file src/base/commandlineflags.h
Hunk #1 succeeded at 58 with fuzz 2 (offset 1 line).
Hunk #2 FAILED at 127.
1 out of 2 hunks FAILED -- saving rejects to file src/base/commandlineflags.h.rej
can't find file to patch at input line 78
Perhaps you used the wrong -p or --strip option?
The text leading up to this was:
--------------------------
|diff --git a/src/base/mutex.h b/src/base/mutex.h
|index e82c597f..a58c1412 100644
|--- a/src/base/mutex.h
|+++ b/src/base/mutex.h
--------------------------
File to patch:
Skip this patch? [y]
Skipping patch.
1 out of 1 hunk ignored
patching file src/config.h.cmake.in
Hunk #1 succeeded at 19 with fuzz 2 (offset -15 lines).
can't find file to patch at input line 107
Perhaps you used the wrong -p or --strip option?
The text leading up to this was:
--------------------------
|diff --git a/src/glog/logging.h.in b/src/glog/logging.h.in
|index 95a573b1..54cd838f 100644
|--- a/src/glog/logging.h.in
|+++ b/src/glog/logging.h.in
--------------------------
File to patch:
Skip this patch? [y]
Skipping patch.
2 out of 2 hunks ignored
can't find file to patch at input line 137
Perhaps you used the wrong -p or --strip option?
The text leading up to this was:
--------------------------
|diff --git a/src/glog/vlog_is_on.h.in b/src/glog/vlog_is_on.h.in
|index 7526fc34..16e60f46 100644
|--- a/src/glog/vlog_is_on.h.in
Running phase: unpackPhase
@nix { "action": "setPhase", "phase": "unpackPhase" }
unpacking source archive /nix/store/hqvmxdgmknd4hq0gyfw918s0561iv33z-source
source root is source
Running phase: patchPhase
@nix { "action": "setPhase", "phase": "patchPhase" }
patching file CMakeLists.txt
Hunk #1 succeeded at 35 with fuzz 2 (offset -4 lines).
Hunk #2 FAILED at 88.
Hunk #3 succeeded at 999 with fuzz 1 (offset -27 lines).
1 out of 3 hunks FAILED -- saving rejects to file CMakeLists.txt.rej
patching file src/base/commandlineflags.h
Hunk #1 succeeded at 58 with fuzz 2 (offset 1 line).
Hunk #2 FAILED at 127.
1 out of 2 hunks FAILED -- saving rejects to file src/base/commandlineflags.h.rej
can't find file to patch at input line 78
Perhaps you used the wrong -p or --strip option?
The text leading up to this was:
--------------------------
|diff --git a/src/base/mutex.h b/src/base/mutex.h
|index e82c597f..a58c1412 100644
|--- a/src/base/mutex.h
|+++ b/src/base/mutex.h
--------------------------
File to patch:
Skip this patch? [y]
Skipping patch.
1 out of 1 hunk ignored
patching file src/config.h.cmake.in
Hunk #1 succeeded at 19 with fuzz 2 (offset -15 lines).
can't find file to patch at input line 107
Perhaps you used the wrong -p or --strip option?
The text leading up to this was:
--------------------------
|diff --git a/src/glog/logging.h.in b/src/glog/logging.h.in
|index 95a573b1..54cd838f 100644
|--- a/src/glog/logging.h.in
|+++ b/src/glog/logging.h.in
--------------------------
File to patch:
Skip this patch? [y]
Skipping patch.
2 out of 2 hunks ignored
can't find file to patch at input line 137
Perhaps you used the wrong -p or --strip option?
The text leading up to this was:
--------------------------
|diff --git a/src/glog/vlog_is_on.h.in b/src/glog/vlog_is_on.h.in
|index 7526fc34..16e60f46 100644
|--- a/src/glog/vlog_is_on.h.in
|+++ b/src/glog/vlog_is_on.h.in
--------------------------
File to patch:
Skip this patch? [y]
Skipping patch.
2 out of 2 hunks ignored
patching file src/logging.cc
Hunk #1 succeeded at 120 with fuzz 2 (offset 17 lines).
Hunk #2 succeeded at 275 (offset -78 lines).
Hunk #3 FAILED at 724.
Hunk #4 succeeded at 792 (offset 42 lines).
Hunk #5 succeeded at 834 (offset 42 lines).
Hunk #6 FAILED at 811.
Hunk #7 FAILED at 838.
Hunk #8 FAILED at 865.
Hunk #9 FAILED at 874.
Hunk #10 FAILED at 1035.
Hunk #11 FAILED at 1086.
Hunk #12 FAILED at 1128.
Hunk #13 FAILED at 1168.
Hunk #14 FAILED at 1256.
Hunk #15 FAILED at 1287.
Hunk #16 succeeded at 1333 with fuzz 1 (offset 23 lines).
Hunk #17 FAILED at 1351.
Hunk #18 FAILED at 1667.
Hunk #19 FAILED at 1675.
Hunk #20 FAILED at 1706.
Hunk #21 succeeded at 1767 (offset 18 lines).
Hunk #22 succeeded at 1829 (offset 18 lines).
Hunk #23 succeeded at 1858 (offset 18 lines).
Hunk #24 FAILED at 1894.
Hunk #25 FAILED at 2241.
Hunk #26 FAILED at 2341.
Hunk #27 FAILED at 2657.
Hunk #28 FAILED at 2676.
20 out of 28 hunks FAILED -- saving rejects to file src/logging.cc.rej
patching file src/raw_logging.cc
Hunk #1 succeeded at 146 (offset 23 lines).
patching file src/utilities.cc
Hunk #1 FAILED at 141.
1 out of 1 hunk FAILED -- saving rejects to file src/utilities.cc.rej
patching file src/vlog_is_on.cc
Hunk #1 FAILED at 43.
Hunk #2 FAILED at 60.
Hunk #3 succeeded at 116 with fuzz 2 (offset -16 lines).
Hunk #4 succeeded at 149 (offset -16 lines).
2 out of 4 hunks FAILED -- saving rejects to file src/vlog_is_on.cc.rej
```
