From: "GaetanLepage" <GaetanLepage@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] python3Packages.ducc0: 0.36.0 -> 0.37.1
Date: Tue, 11 Mar 2025 12:26:48 +0000
Message-ID: <388941.c2713992352@nixpkgs.nixlore.dev>
In-Reply-To: <388941@nixpkgs.nixlore.dev>
References: <388941@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/388941#issuecomment-2713992352
X-GitHub-Login: GaetanLepage
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

`nifty8`'s tests are failing:
```
=========================== short test summary info ============================
FAILED test/test_operators/test_harmonic_transform_operator.py::test_normalisation[complex64-space0] - RuntimeError:
FAILED test/test_operators/test_harmonic_transform_operator.py::test_dotsht[128-float32] - RuntimeError:
FAILED test/test_operators/test_harmonic_transform_operator.py::test_dotsht[128-complex64] - RuntimeError:
FAILED test/test_operators/test_harmonic_transform_operator.py::test_dotsht[256-float32] - RuntimeError:
FAILED test/test_operators/test_harmonic_transform_operator.py::test_dotsht[256-complex64] - RuntimeError:
FAILED test/test_operators/test_harmonic_transform_operator.py::test_dotsht2[128-float32] - RuntimeError:
FAILED test/test_operators/test_harmonic_transform_operator.py::test_dotsht2[128-complex64] - RuntimeError:
FAILED test/test_operators/test_harmonic_transform_operator.py::test_dotsht2[256-float32] - RuntimeError:
FAILED test/test_operators/test_harmonic_transform_operator.py::test_dotsht2[256-complex64] - RuntimeError:
FAILED test/test_operators/test_harmonic_transform_operator.py::test_normalisation[float32-space0] - RuntimeError:
= 10 failed, 4843 passed, 336 skipped, 2 xfailed, 30 warnings in 61.27s (0:01:01) =
```
```
>       res = self.sjob.alm2map(res)
E       RuntimeError:
E       /build/source/src/ducc0/bindings/pybind_utils.h: 120 (ducc0::detail_mav::cfmav<T> ducc0::detail_pybind::to_cfmav(const CNpArr&, const std::string&) [with T = std::complex<do>
E
E       Assertion failure
E       data type mismatch

nifty8/operators/harmonic_operators.py:249: RuntimeError
```
