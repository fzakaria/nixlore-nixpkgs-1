From: "nim65s" <nim65s@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] mim-solvers: 0.0.5 -> 0.1.0
Date: Fri, 21 Mar 2025 22:05:30 +0000
Message-ID: <391930.c2744555766@nixpkgs.nixlore.dev>
In-Reply-To: <391930@nixpkgs.nixlore.dev>
References: <391930@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/391930#issuecomment-2744555766
X-GitHub-Login: nim65s
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

on aarch64-darwin, python bindings fail with:
```python
1/11 Test  #3: py-test-clqr-osqp ................***Failed    5.36 sec
/nix/store/16q986kvqiv4hjgq17fbc5903zv3jlmq-python3.12-osqp-0.6.7.post3/lib/python3.12/site-packages/osqp/utils.py:118: UserWarning: Converting sparse P to a CSC (compressed sparse column) matrix. (It may take a while...)
  warn("Converting sparse P to a CSC " +
/nix/store/16q986kvqiv4hjgq17fbc5903zv3jlmq-python3.12-osqp-0.6.7.post3/lib/python3.12/site-packages/osqp/utils.py:122: UserWarning: Converting sparse A to a CSC (compressed sparse column) matrix. (It may take a while...)
  warn("Converting sparse A to a CSC " +
-------------------------------------------- TEST OSQP ---------------------------------------------
iter   merit     cost ||gaps|| ||Constraint|| ||(dx,du)||        step      KKT QP Iters
   1 2.7720e+04 2.0920e+04 2.9195e+02 3.8800e+02 6.1840e+00 1.0000 2.0081e+03  550
iter   merit     cost ||gaps|| ||Constraint|| ||(dx,du)||        step      KKT QP Iters
- Primal residual: 1.1e-13
- Dual residual: 9.2e-09
   1 2.7720e+04 2.0920e+04 2.9195e+02 3.8800e+02 6.1840e+00 1.0000 2.0081e+03 5875
Traceback (most recent call last):
  File "/tmp/nix-build-mim-solvers-0.1.0.drv-0/source/tests/python/test_clqr_osqp.py", line 47, in <module>
    assert ddp1.qp_iters == ddp2.qp_iters
           ^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^
AssertionError
```
But this is known upstream (https://github.com/machines-in-motion/mim_solvers/issues/52), and I don’t think this is blocking
