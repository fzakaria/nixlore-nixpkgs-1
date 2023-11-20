From: "leungbk" <leungbk@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Build failure: `fahcontrol`
Date: Mon, 20 Nov 2023 09:25:18 +0000
Message-ID: <268675@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/268675
X-GitHub-Login: leungbk
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Steps To Reproduce

Steps to reproduce the behavior:
1. build `fahcontrol` on latest `nixos-unstable` (e4ad989506ec7d71f7302cc3067abd82730a4beb)

### Build log
```
error: builder for '/nix/store/8pv2wlc1iwrk87z0khg3ii4pdq44s9ir-python2.7-pycairo-1.18.2.drv' failed with exit code 1;
       last 10 log lines:
       >         with cairo.SVGSurface(None, 10, 10) as surface:
       > >           assert surface.get_document_unit() == cairo.SVGUnit.PT
       > E           AssertionError: assert cairo.SVGUnit.USER == cairo.SVGUnit.PT
       > E            +  where cairo.SVGUnit.USER = <built-in method get_document_unit of cairo.SVGSurface object at 0x7ffff7154c90>()
       > E            +    where <built-in method get_document_unit of cairo.SVGSurface object at 0x7ffff7154c90> = <cairo.SVGSurface object at 0x7ffff7154c90>.get_document_unit
       > E            +  and   cairo.SVGUnit.PT = <type 'cairo.SVGUnit'>.PT
       > E            +    where <type 'cairo.SVGUnit'> = cairo.SVGUnit
       >
       > tests/test_surface.py:262: AssertionError
       > =============== 1 failed, 258 passed, 4 skipped in 1.35 seconds ================
       For full logs, run 'nix log /nix/store/8pv2wlc1iwrk87z0khg3ii4pdq44s9ir-python2.7-pycairo-1.18.2.drv'.
error: 1 dependencies of derivation '/nix/store/yyh1nk3jggq6spsi96ml5ch1cqzb5qkj-python-2.7.18.7-env.drv' failed to build
error: 1 dependencies of derivation '/nix/store/966ck799lgf3n56dp05d5j23cr1drhf8-fahcontrol-7.6.21.drv' failed to build
error: 1 dependencies of derivation '/nix/store/1rwrhg6cw7n25yj53wazgp96cy849y7g-system-path.drv' failed to build
error: 1 dependencies of derivation '/nix/store/rxddci5p3r81b732sr2pmjkjamm3fj9n-nixos-system-leungbk-nixos-23.11.20231119.e4ad989.drv' failed to build
```
### Notify maintainers

@zimbatm

---
GitHub: https://github.com/NixOS/nixpkgs/issues/268675
