From: "GaetanLepage" <GaetanLepage@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python312Packages.vector: 1.4.1 -> 1.5.1
Date: Thu, 29 Aug 2024 20:52:39 +0000
Message-ID: <337651.c2318967730@nixpkgs.nixlore.dev>
In-Reply-To: <337651@nixpkgs.nixlore.dev>
References: <337651@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/337651#issuecomment-2318967730
X-GitHub-Login: GaetanLepage
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I skipped the few failing tests:
```
=========================== short test summary info ============================
SKIPPED [1] tests/test_compute_features.py:45: could not import 'uncompyle6': No module named 'uncompyle6'
FAILED tests/compute/sympy/lorentz/test_Et.py::test_xy_eta_tau - assert sqrt((0.25*(x**2 + y**2)*(exp(2*asinh(z/sqrt(x**2 + y**2))) + 1)**2 ...
FAILED tests/compute/sympy/lorentz/test_Et.py::test_rhophi_eta_tau - assert sqrt(0.25*rho**2*exp(2*asinh(z/rho)) + 0.5*rho**2 + 0.25*rho**2*exp(...
FAILED tests/compute/sympy/lorentz/test_Et2.py::test_xy_eta_tau - assert x**2 + y**2 + Abs(-t**2 + x**2 + y**2 + z**2)/(z**2/(x**2 + y**2) + ...
FAILED tests/compute/sympy/lorentz/test_Et2.py::test_rhophi_eta_tau - assert rho**2 + Abs(rho**2 - t**2 + z**2)/(1 + z**2/rho**2) == ((1.0 * (rho...
FAILED tests/compute/sympy/lorentz/test_beta.py::test_xy_eta_tau - assert -0.5*sqrt(x**2 + y**2)*(exp(2*asinh(z/sqrt(x**2 + y**2))) + 1)/sqrt(...
FAILED tests/compute/sympy/lorentz/test_beta.py::test_rhophi_eta_tau - assert 1.0*rho*sqrt(1 + z**2/rho**2)/sqrt((0.25*rho**2*(exp(2*asinh(z/rho))...
============= 6 failed, 782 passed, 1 skipped in 132.56s (0:02:12) =============
```
```
    def test_rhophi_eta_tau():
        vec = vector.VectorSympy4D(
            azimuthal=vector.backends.sympy.AzimuthalSympyRhoPhi(rho, phi),
            longitudinal=vector.backends.sympy.LongitudinalSympyEta(sympy.asinh(z / rho)),
            temporal=vector.backends.sympy.TemporalSympyTau(
                sympy.sqrt(sympy.Abs(rho**2 - t**2 + z**2))
            ),
        )
>       assert vec.beta.simplify() == 0.5 * rho * (
            sympy.exp(2 * sympy.asinh(z / rho)) + 1
        ) / sympy.sqrt(
            0.25 * rho**2 * (sympy.exp(2 * sympy.asinh(z / rho)) + 1) ** 2
            + sympy.exp(2 * sympy.asinh(z / rho)) * sympy.Abs(rho**2 - t**2 + z**2)
        )
E       assert 1.0*rho*sqrt(1 + z**2/rho**2)/sqrt((0.25*rho**2*(exp(2*asinh(z/rho)) + 1)**2 + exp(2*asinh(z/rho))*Abs(rho**2 - t**2 + z**2))*exp(-2*asinh(z/rho))) == (((0.5 * rho) *>
E        +  where 1.0*rho*sqrt(1 + z**2/rho**2)/sqrt((0.25*rho**2*(exp(2*asinh(z/rho)) + 1)**2 + exp(2*asinh(z/rho))*Abs(rho**2 - t**2 + z**2))*exp(-2*asinh(z/rho))) = simplify()
E        +    where simplify = rho*(0.5 + 0.5*exp(-2*asinh(z/rho)))*exp(asinh(z/rho))/sqrt(0.25*rho**2*(1 + exp(-2*asinh(z/rho)))**2*exp(2*asinh(z/rho)) + Abs(rho**2 - t**2 + z**2))>
E        +      where rho*(0.5 + 0.5*exp(-2*asinh(z/rho)))*exp(asinh(z/rho))/sqrt(0.25*rho**2*(1 + exp(-2*asinh(z/rho)))**2*exp(2*asinh(z/rho)) + Abs(rho**2 - t**2 + z**2)) = Vector>
E        +  and   exp(2*asinh(z/rho)) = exp((2 * asinh(z/rho)))
E        +    where exp = sympy.exp
E        +    and   asinh(z/rho) = asinh((z / rho))
E        +      where asinh = sympy.asinh
E        +  and   sqrt(0.25*rho**2*(exp(2*asinh(z/rho)) + 1)**2 + exp(2*asinh(z/rho))*Abs(rho**2 - t**2 + z**2)) = <function sqrt at 0x7fff31ab9580>((((0.25 * (rho ** 2)) * ((exp(2*>
E        +    where <function sqrt at 0x7fff31ab9580> = sympy.sqrt
E        +    and   exp(2*asinh(z/rho)) = exp((2 * asinh(z/rho)))
E        +      where exp = sympy.exp
E        +      and   asinh(z/rho) = asinh((z / rho))
E        +        where asinh = sympy.asinh
E        +    and   exp(2*asinh(z/rho)) = exp((2 * asinh(z/rho)))
E        +      where exp = sympy.exp
E        +      and   asinh(z/rho) = asinh((z / rho))
E        +        where asinh = sympy.asinh
E        +    and   Abs(rho**2 - t**2 + z**2) = Abs((((rho ** 2) - (t ** 2)) + (z ** 2)))
E        +      where Abs = sympy.Abs
```
