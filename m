From: "ConnorBaker" <ConnorBaker@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python3Packages.warp-lang: 1.7.2.post1 -> 1.8.0
Date: Tue, 08 Jul 2025 05:47:16 +0000
Message-ID: <422104.c3047451778@nixpkgs.nixlore.dev>
In-Reply-To: <422104@nixpkgs.nixlore.dev>
References: <422104@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/422104#issuecomment-3047451778
X-GitHub-Login: ConnorBaker
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I don't know why it keeps failing for me, but I think the issue is either my hardware or driver version.

```console
======================================================================
test_tile_math_singular_matrices_cuda_0 (warp.tests.tile.test_tile_mathdx.TestTileMathDx.test_tile_math_singular_matrices_cuda_0)
----------------------------------------------------------------------
Traceback (most recent call last):
  File "/nix/store/jw85519hwl2v45z5zx2fnh3c48rbknmw-python3.13-warp-lang-1.8.0/lib/python3.13/site-packages/warp/tests/unittest_utils.py", line 258, in test_func
    func(self, device, **kwargs)
    ~~~~^^^^^^^^^^^^^^^^^^^^^^^^
  File "/nix/store/jw85519hwl2v45z5zx2fnh3c48rbknmw-python3.13-warp-lang-1.8.0/lib/python3.13/site-packages/warp/tests/tile/test_tile_mathdx.py", line 608, in test_tile_math_singular_matrices
    assert np.isnan(x_wp.numpy()).any()
           ~~~~~~~~~~~~~~~~~~~~~~~~~~^^
AssertionError

----------------------------------------------------------------------
Ran 5911 tests in 245.958s

FAILED (failures=1, skipped=45)
ERROR: source: warp-lang-unit-tests-cpu-cuda failed
```

```console
[connorbaker@nixos-desktop:~/nixpkgs]$ nix run .#nix-info -- -m
 - system: `"x86_64-linux"`
 - host os: `Linux 6.14.11, NixOS, 25.11 (Xantusia), 25.11.20250619.08f2208`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Determinate Nix 3.6.6) 2.29.0`
 - nixpkgs: `/nix/store/diqxi9sld4g39c3yc3kw4s03drb4sikd-source`
```

```console
[connorbaker@nixos-desktop:~/nixpkgs]$ nvidia-smi 
Tue Jul  8 05:46:38 2025       
+-----------------------------------------------------------------------------------------+
| NVIDIA-SMI 575.64                 Driver Version: 575.64         CUDA Version: 12.9     |
|-----------------------------------------+------------------------+----------------------+
| GPU  Name                 Persistence-M | Bus-Id          Disp.A | Volatile Uncorr. ECC |
| Fan  Temp   Perf          Pwr:Usage/Cap |           Memory-Usage | GPU-Util  Compute M. |
|                                         |                        |               MIG M. |
|=========================================+========================+======================|
|   0  NVIDIA GeForce RTX 4090        Off |   00000000:01:00.0 Off |                  Off |
|  0%   34C    P8             11W /  500W |       1MiB /  24564MiB |      0%      Default |
|                                         |                        |                  N/A |
+-----------------------------------------+------------------------+----------------------+
                                                                                         
+-----------------------------------------------------------------------------------------+
| Processes:                                                                              |
|  GPU   GI   CI              PID   Type   Process name                        GPU Memory |
|        ID   ID                                                               Usage      |
|=========================================================================================|
|  No running processes found                                                             |
+-----------------------------------------------------------------------------------------+
```
