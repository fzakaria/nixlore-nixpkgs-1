From: "yzx9" <yzx9@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python3Packages.warp-lang: 1.7.2.post1 -> 1.8.0
Date: Sun, 06 Jul 2025 02:15:19 +0000
Message-ID: <422104.c3040547612@nixpkgs.nixlore.dev>
In-Reply-To: <422104@nixpkgs.nixlore.dev>
References: <422104@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/422104#issuecomment-3040547612
X-GitHub-Login: yzx9
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I’m unable to reproduce the bug. I’m running the test on `x86_64-linux` using the `nixpkgs-unstable` channel on NixOS, with an NVIDIA GeForce RTX 4090.

I noticed that this test is only enabled with the latest CUDA. I'm not sure if is related
```python
@unittest.skipUnless(
    wp.context.runtime.core.wp_cuda_toolkit_version() >= 12060, "CUDA toolkit version is less than 12.6"
)
def test_tile_math_singular_matrices(test, device):
```
system information
```sh
> NIXPKGS_ALLOW_UNFREE=1 nix build --impure .\#python3Packages.warp-lang.passthru.tests.cuda.cudaOnly --rebuild

> nix-shell -p nix-info --run "nix-info -m"
 - system: `"x86_64-linux"`
 - host os: `Linux 6.12.34, NixOS, 25.11 (Xantusia), 25.11.20250622.3078b9a`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.28.3`
 - nixpkgs: `/nix/store/k6987jxyszl0ii13inj67pim1j4rbcaz-source`

> nvidia-smi
Sun Jul  6 10:10:27 2025       
+-----------------------------------------------------------------------------------------+
| NVIDIA-SMI 570.169                Driver Version: 570.169        CUDA Version: 12.8     |
|-----------------------------------------+------------------------+----------------------+
| GPU  Name                 Persistence-M | Bus-Id          Disp.A | Volatile Uncorr. ECC |
| Fan  Temp   Perf          Pwr:Usage/Cap |           Memory-Usage | GPU-Util  Compute M. |
|                                         |                        |               MIG M. |
|=========================================+========================+======================|
|   0  NVIDIA GeForce RTX 4090        Off |   00000000:01:00.0 Off |                  Off |
| 31%   31C    P8             14W /  450W |       1MiB /  24564MiB |      0%      Default |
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
