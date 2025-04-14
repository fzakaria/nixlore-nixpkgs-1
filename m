From: "doronbehar" <doronbehar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] python312Package.mpi4py: align with upstream checkPhase
Date: Mon, 14 Apr 2025 11:01:51 +0000
Message-ID: <398388.c2801333267@nixpkgs.nixlore.dev>
In-Reply-To: <398388@nixpkgs.nixlore.dev>
References: <398388@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/398388#issuecomment-2801333267
X-GitHub-Login: doronbehar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Hmm I'm not sure about this... It seems to me like there are lots of failures that don't fail the build now, and produce lines like this:
```
[1744624545.621767] [localhost:379  :0]       tcp_iface.c:912  UCX  ERROR scandir(/sys/class/net) failed: No such file or directory
[localhost:00379] osc_ucx_component.c:369  Error: OSC UCX component priority set inside component query failed 
```
I also tested the `pytestCheckHook` approach with `mpich`, and haven't encountered failures everywhere, only in:
```
test/test_util_pool.py FFF..F..FFFFFF.FFF.....................
```
And:
```
demo/futures/test_futures.py F..F..F..
```
Unfortunately, these failures caused Pytest to crash, which makes the debugging process harder. I did manage to find a mention of these failures in upstream's bug tracker at:

- https://github.com/mpi4py/mpi4py/issues/418

And hence I'd suggest you to cherry-pick the following commit instead of your last:
```patch
commit 86e89a3bf195fc9cd9e3ddb1642b1172fcbf8308
Author: Doron Behar <doron.behar@gmail.com>
Date:   Mon Apr 14 13:59:14 2025 +0300

    python312Packages.mpi4py: disable failing tests with mpich

diff --git a/pkgs/development/python-modules/mpi4py/default.nix b/pkgs/development/python-modules/mpi4py/default.nix
index 05208b24abda..5e1eecd4421a 100644
--- a/pkgs/development/python-modules/mpi4py/default.nix
+++ b/pkgs/development/python-modules/mpi4py/default.nix
@@ -40,6 +40,14 @@ buildPythonPackage rec {
     pytestCheckHook
     mpiCheckPhaseHook
   ];
+  disabledTestPaths = lib.optionals (mpi.pname == "mpich") [
+    # These tests from some reason cause pytest to crash, and therefor it is
+    # hard to debug them. Upstream mentions these tests to raise issues in
+    # https://github.com/mpi4py/mpi4py/issues/418  but the workaround suggested
+    # there (setting MPI4PY_RC_RECV_MPROBE=0) doesn't work.
+    "test/test_util_pool.py"
+    "demo/futures/test_futures.py"
+  ];
 
   passthru = {
     inherit mpi;
```
Note how the advantage of `pytestCheckHook` plays an important role here - being able to declaratively, via Nix disable specific tests and tests files.
