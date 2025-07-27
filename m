From: "zhaofengli" <zhaofengli@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] papi: 7.1.0 -> 7.2.0
Date: Sun, 27 Jul 2025 20:57:14 +0000
Message-ID: <423111.c3124722997@nixpkgs.nixlore.dev>
In-Reply-To: <423111@nixpkgs.nixlore.dev>
References: <423111@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/423111#issuecomment-3124722997
X-GitHub-Login: zhaofengli
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The test suite of `haskellPackages.tasty-papi` may need to be disabled because the counter is not available from within the build sandbox.

On my x86-64 machine, reverting this update and rebuilding `haskellPackages.tasty-papi` with papi 7.1.0 (Lix 2.93.2) results in a similar failure, so the regression may have been caused by sandboxing changes in the Nix version used in Hydra:

```
Test suite tasty-papi-run: RUNNING...
All
  Fib
    6:                FAIL
      Exception: PAPI: Failed to add counter TOT_INS: Permission level does not permit operation [-15]
      CallStack (from HasCallStack):
        error, called at ./Test/Tasty/PAPI.hs:267:9 in tasty-papi-0.1.2.0-61mBx2diBjOK2oAxWMTVc5:Test.Tasty.PAPI
[...]
```

If we look at the availability of `TOS_INS` as reported by `papi_avail` inside the build sandbox, papi 7.1.0 returns `Yes` (but not actually usable) and 7.2.0 returns `No` (which I think is more correct):

```nix
# Just for checking outputs only, will not successfully build
let
  pkgs = import ./. {};
in pkgs.runCommand "papi-avail-tot-ins" {} ''
  ${pkgs.papi}/bin/papi_avail | grep TOT_INS
''
```
