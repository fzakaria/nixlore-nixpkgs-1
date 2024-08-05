From: "kkoniuszy" <kkoniuszy@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] haskellPackages.hledger_1_34: add overrides for dependencies and extra files
Date: Mon, 05 Aug 2024 20:59:30 +0000
Message-ID: <332377.c2269908336@nixpkgs.nixlore.dev>
In-Reply-To: <332377@nixpkgs.nixlore.dev>
References: <332377@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/332377#issuecomment-2269908336
X-GitHub-Login: kkoniuszy
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The results of `nixpkgs-review` aren't too useful, it doesn't seem to pick up these changes and only checks the top-level hledger packages which didn't really change.

---

Result of `nixpkgs-review` run on x86_64-linux [1](https://github.com/Mic92/nixpkgs-review)

  2 packages failed to build:

- ledger-autosync
- ledger-autosync.dist

  7 packages built:

- hledger
- hledger-ui
- hledger-utils (python312Packages.hledger-utils)
- hledger-utils.dist (python312Packages.hledger-utils.dist)
- hledger-web
- python311Packages.hledger-utils
- python311Packages.hledger-utils.dist

That `ledger-autosync` build failure is unrelated to this PR, it's just some Python problem.
```
       > ImportError while loading conftest '/build/source/tests/conftest.py'.
       > tests/conftest.py:25: in <module>
       >     from ledgerautosync.ledgerwrap import HLedger, Ledger, LedgerPython
       > ledgerautosync/ledgerwrap.py:21: in <module>
       >     import distutils.spawn
       > E   ModuleNotFoundError: No module named 'distutils'
```
