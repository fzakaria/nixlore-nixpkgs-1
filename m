From: "ghost" <ghost@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python311Packages.cvxpy: fix build
Date: Sun, 14 Jan 2024 01:59:41 +0000
Message-ID: <280823.c1890821826@nixpkgs.nixlore.dev>
In-Reply-To: <280823@nixpkgs.nixlore.dev>
References: <280823@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/280823#issuecomment-1890821826
X-GitHub-Login: ghost
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I have not seen the error this PR claims to fix but all builds seem to be [failing](https://logs.ofborg.org/?key=nixos/nixpkgs.280823&attempt_id=706369ff-9544-4c61-b869-bca85792e577) due to a missing package dependency.
```console
Checking runtime dependencies for cvxpy-1.4.1-cp311-cp311-macosx_11_0_arm64.whl
  - clarabel not installed
error: builder for '/nix/store/4l6dppjl35jyk7pq21clhj2850h13b44-python3.11-cvxpy-1.4.1.drv' failed with exit code 1;
       last 10 log lines:
       > adding 'cvxpy-1.4.1.dist-info/RECORD'
       > removing build/bdist.macosx-11.0-arm64/wheel
       > Successfully built cvxpy-1.4.1-cp311-cp311-macosx_11_0_arm64.whl
       > Finished creating a wheel...
       > Finished executing pypaBuildPhase
       > buildPhase completed in 40 seconds
       > Running phase: pythonRuntimeDepsCheckHook
       > Executing pythonRuntimeDepsCheck
       > Checking runtime dependencies for cvxpy-1.4.1-cp311-cp311-macosx_11_0_arm64.whl
       >   - clarabel not installed
       For full logs, run 'nix log /nix/store/4l6dppjl35jyk7pq21clhj2850h13b44-python3.11-cvxpy-1.4.1.drv'.
```

I added clarabel in PR https://github.com/NixOS/nixpkgs/pull/280682 and cvxpy builds fine on linux and darwin
