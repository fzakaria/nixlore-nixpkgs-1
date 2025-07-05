From: "ConnorBaker" <ConnorBaker@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python3Packages.warp-lang: 1.7.2.post1 -> 1.8.0
Date: Sat, 05 Jul 2025 19:54:42 +0000
Message-ID: <422104.c3039810527@nixpkgs.nixlore.dev>
In-Reply-To: <422104@nixpkgs.nixlore.dev>
References: <422104@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/422104#issuecomment-3039810527
X-GitHub-Login: ConnorBaker
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

What system are you using to run the GPU tests? I'm consistently seeing a failure with the `cudaOnly` test:

## `nixpkgs-review` result

Generated using [`nixpkgs-review`](https://github.com/Mic92/nixpkgs-review).

Command: `nixpkgs-review pr 422104 --extra-nixpkgs-config '{
  allowAliases = false;
  allowBroken = false;
  allowUnfree = true;
  checkMeta = true;
  contentAddressedByDefault = false;
  cudaCapabilities = [ "8.9" ];
  cudaSupport = true;
}' --package python3Packages.warp-lang.passthru.tests`
Commit: `9a7e2400177bb674f6ebc89e735364f6d8df694a`

---
### `x86_64-linux`

  :x: 1 package failed to build:

- python3Packages.warp-lang.passthru.tests.cuda.cudaOnly

  :white_check_mark: 2 packages built:

- python3Packages.warp-lang.passthru.tests.cpu
- python3Packages.warp-lang.passthru.tests.cuda.cudaWithLibmathDx

---

Error logs: `x86_64-linux`

python3Packages.warp-lang.passthru.tests.cuda.cudaOnly
<pre>Module warp.tests.tile.test_tile 70c83b6 load on device 'cuda:0' took 3545.61 ms  (compiled)
test_tile_untile_cuda_0 (warp.tests.tile.test_tile.TestTile.test_tile_untile_cuda_0) ... ok

======================================================================
test_tile_math_singular_matrices_cuda_0 (warp.tests.tile.test_tile_mathdx.TestTileMathDx.test_tile_math_singular_matrices_cuda_0)
----------------------------------------------------------------------
Traceback (most recent call last):
  File "/nix/store/1s8bf62nmr4snlabhnjj9ncfaym2rhh7-python3.13-warp-lang-1.8.0/lib/python3.13/site-packages/warp/tests/unittest_utils.py", line 258, in test_func
    func(self, device, **kwargs)
    ~~~~^^^^^^^^^^^^^^^^^^^^^^^^
  File "/nix/store/1s8bf62nmr4snlabhnjj9ncfaym2rhh7-python3.13-warp-lang-1.8.0/lib/python3.13/site-packages/warp/tests/tile/test_tile_mathdx.py", line 608, in test_tile_math_singular_matrices
    assert np.isnan(x_wp.numpy()).any()
           ~~~~~~~~~~~~~~~~~~~~~~~~~~^^
AssertionError

----------------------------------------------------------------------
Ran 5911 tests in 252.670s

FAILED (failures=1, skipped=45)
ERROR: source: warp-lang-unit-tests-cpu-cuda failed</pre>
