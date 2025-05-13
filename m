From: "sheepforce" <sheepforce@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/9] treewide: use `ctestCheckHook` (part 1)
Date: Tue, 13 May 2025 16:32:22 +0000
Message-ID: <406011.c2877226325@nixpkgs.nixlore.dev>
In-Reply-To: <406011@nixpkgs.nixlore.dev>
References: <406011@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/406011#issuecomment-2877226325
X-GitHub-Login: sheepforce
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> ```
> $ nix log /nix/store/jclrlb47smn5fr4fiipg7c3f893w8nzg-SIRIUS-7.6.2.drv
> 31/35 Test #27: test_gaunt_coeff_3 ...............   Passed   41.61 sec
> 32/35 Test #14: test_rot_ylm .....................   Passed   45.50 sec
> 33/35 Test #18: test_mempool .....................   Passed  151.45 sec
> 34/35 Test #16: test_wf_ortho_1 ..................   Passed  1403.42 sec
> 35/35 Test #28: test_gaunt_coeff_4 ...............***Timeout 1499.80 sec
> 
> 
> 97% tests passed, 1 tests failed out of 35
> 
> Total Test time (real) = 1500.14 sec
> 
> The following tests FAILED:
>          28 - test_gaunt_coeff_4 (Timeout)
> Errors while running CTest
> ```

Ah well, timeouts happen, especially on slower CPUs or with heave load on the cores from different processes. This test passes for me within 160 seconds. Also commonly [passes on the hydra](https://hydra.nixos.org/job/nixos/trunk-combined/nixpkgs.python312Packages.sirius.x86_64-linux), so I think we are fine here :)
