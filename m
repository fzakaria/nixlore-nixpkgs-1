From: "V3ntus" <V3ntus@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: python3Packages.jaxlib-build: 0.4.28 -> 0.5
Date: Tue, 31 Dec 2024 17:54:58 +0000
Message-ID: <362120.c2566626891@nixpkgs.nixlore.dev>
In-Reply-To: <362120@nixpkgs.nixlore.dev>
References: <362120@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/362120#issuecomment-2566626891
X-GitHub-Login: V3ntus
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Experiencing this on `nixos-unstable` 88195a94f390381c6afcdaa933c2f6ff93959cb4:
```
warning: Git tree '/root/nixos' is dirty
building the system configuration...
warning: Git tree '/root/nixos' is dirty
error: builder for '/nix/store/ny312wicgi2aqvs8j2jv0m3s805lw497-python3.12-jax-0.4.28.drv' failed with exit code 1;
       last 25 log lines:
       >       with np.errstate(invalid='ignore'):
       >         # TODO(phawkins): surprisingly, assert_allclose sometimes reports invalid
       >         # value errors. It should not do that.
       > >       np.testing.assert_allclose(a, b, **kw, err_msg=err_msg)
       > E       AssertionError:
       > E       Not equal to tolerance rtol=1e-07, atol=0
       > E
       > E       Mismatched elements: 7 / 12 (58.3%)
       > E       Max absolute difference among violations: 6
       > E       Max relative difference among violations: inf
       > E        ACTUAL: array([[4294967294, 4294967293, 4294967293, 4294967293],
       > E              [         0,          0,          0,          0],
       > E              [         0, 4294967294, 4294967294, 4294967290]], dtype=uint32)
       > E        DESIRED: array([[0, 0, 0, 0],
       > E              [0, 0, 0, 0],
       > E              [0, 0, 0, 0]], dtype=uint32)
       >
       > jax/_src/public_test_util.py:127: AssertionError
       > =========================== short test summary info ============================
       > FAILED tests/lax_numpy_reducers_test.py::JaxNumpyReducerTests::testCumulativeSum0 - AssertionError:
       > ERROR tests/lax_numpy_test.py - ValueError: matvec: Input operand 0 does not have enough dimensions (has 1,...
       > ERROR tests/lax_numpy_test.py - ValueError: matvec: Input operand 0 does not have enough dimensions (has 1,...
       > ERROR tests/lax_numpy_test.py - ValueError: matvec: Input operand 0 does not have enough dimensions (has 1,...
       > ERROR tests/lax_numpy_test.py - ValueError: matvec: Input operand 0 does not have enough dimensions (has 1,...
       > ===== 1 failed, 22243 passed, 9511 skipped, 4 errors in 3296.32s (0:54:56) =====
       For full logs, run 'nix log /nix/store/ny312wicgi2aqvs8j2jv0m3s805lw497-python3.12-jax-0.4.28.drv'.
error: 1 dependencies of derivation '/nix/store/m9x90jfyw17l1hhn9lhd31i1rhclh1n7-python3.12-nanobind-2.4.0.drv' failed to build
error: 1 dependencies of derivation '/nix/store/bi5bwgy5padqighxkm7q2c9hdf47vgzh-python3.12-soxr-0.5.0.post1.drv' failed to build
error: 1 dependencies of derivation '/nix/store/nppmrps7xhkva537q7hxdjqmnwpa8r38-python3.12-librosa-0.10.2.post1.drv' failed to build
error: 1 dependencies of derivation '/nix/store/y3kn0fn2sqlj98ncc77hpim064vmdlx7-beets-2.2.0.drv' failed to build
error: 1 dependencies of derivation '/nix/store/5pw7v01i94zs0yzj415bqipzcp8pblxz-system-path.drv' failed to build
error: 1 dependencies of derivation '/nix/store/h3ca3jjs5d27fz3czdmh1462gcgymhvz-unit-script-beets-import-soulseek-start.drv' failed to build
error: 1 dependencies of derivation '/nix/store/rasqxlp4d5xq5mxr4i45b7bmi742m4sm-nixos-system-unnamed-25.05.20241229.88195a9.drv' failed to build
```
