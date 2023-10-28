From: "avdv" <avdv@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/6] bazel_6: 6.3.2 -> 6.4.0
Date: Sat, 28 Oct 2023 08:29:50 +0000
Message-ID: <262238.c1783747193@nixpkgs.nixlore.dev>
In-Reply-To: <262238@nixpkgs.nixlore.dev>
References: <262238@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/262238#issuecomment-1783747193
X-GitHub-Login: avdv
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

That worked. Now it's only failing the `pythonBinPath` and `pythonBinPathWithNixHacks` tests, but these also fail for master currently:
```
λ git show
━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━┓
commit 295324df05ab13710f7ded9b4f432de5e97ca3e2 (HEAD -> master, upstream/master, upstream/HEAD) ┃
━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━┻━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━
Merge: 62a60025f7b5 663a3c9e9fc0
Author: Nikolay Korotkiy <sikmir@disroot.org>
Date:   Thu Oct 26 08:58:26 2023 +0400
 
    Merge pull request #263379 from r-ryantm/auto-update/grass
    
    grass: 8.3.0 -> 8.3.1
 

☸ scratchb in nixpkgs on  master [$?] 
λ nix-build -A bazel_6.passthru.tests.pythonBinPath
this derivation will be built:
  /nix/store/k1vj1vig6nbplb7s6vc9r7i59i0xss3b-bazel-test-builtin-rules.drv
building '/nix/store/k1vj1vig6nbplb7s6vc9r7i59i0xss3b-bazel-test-builtin-rules.drv'...
Starting local Bazel server and connecting to it...
Loading: 
Loading: 
Loading: 
Loading: 0 packages loaded
Analyzing: target //python:bin (1 packages loaded, 0 targets configured)
Analyzing: target //python:bin (33 packages loaded, 127 targets configured)
    Fetching repository @local_config_cc; starting
Analyzing: target //python:bin (33 packages loaded, 127 targets configured)
    currently loading: @local_config_cc//
INFO: Analyzed target //python:bin (39 packages loaded, 305 targets configured).
 checking cached actions
INFO: Found 1 target...
 checking cached actions
[0 / 5] 4 actions, 0 running
    Expanding template external/bazel_tools/.../python/py3wrapper.sh; 0s local
    Expanding template python/bin; 0s local
    [Prepa] BazelWorkspaceStatusAction stable-status.txt
    [Prepa] Creating source manifest for //python:bin
Target //python:bin up-to-date:
[5 / 5] checking cached actions
  bazel-bin/python/bin
[5 / 5] checking cached actions
INFO: Elapsed time: 2.606s, Critical Path: 0.03s
[5 / 5] checking cached actions
INFO: 5 processes: 5 internal.
[5 / 5] checking cached actions
INFO: Build completed successfully, 5 total actions
INFO: Running command line: bazel-bin/python/bin
Traceback (most recent call last):
  File "/build/tmp.kpCeNrJ7gD/.cache/bazel/_bazel_nixbld/2898b59ac5a61dc07e72b28a0e3fa2ab/execroot/our_workspace/bazel-out/k8-fastbuild/bin/python/bin.runfiles/our_workspace/python/bin.py", line 1, in <module>
    from lib import foo
ModuleNotFoundError: No module named 'lib'
error: builder for '/nix/store/k1vj1vig6nbplb7s6vc9r7i59i0xss3b-bazel-test-builtin-rules.drv' failed with exit code 1;
       last 10 log lines:
       > INFO: Elapsed time: 2.606s, Critical Path: 0.03s
       > [5 / 5] checking cached actions
       > INFO: 5 processes: 5 internal.
       > [5 / 5] checking cached actions
       > INFO: Build completed successfully, 5 total actions
       > INFO: Running command line: bazel-bin/python/bin
       > Traceback (most recent call last):
       >   File "/build/tmp.kpCeNrJ7gD/.cache/bazel/_bazel_nixbld/2898b59ac5a61dc07e72b28a0e3fa2ab/execroot/our_workspace/bazel-out/k8-fastbuild/bin/python/bin.runfiles/our_workspace/python/bin.py", line 1, in <module>
       >     from lib import foo
       > ModuleNotFoundError: No module named 'lib'
       For full logs, run 'nix log /nix/store/k1vj1vig6nbplb7s6vc9r7i59i0xss3b-bazel-test-builtin-rules.drv'.
```
Any idea what might have caused this to break?
