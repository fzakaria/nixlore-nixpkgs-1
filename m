From: "mweinelt" <mweinelt@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Migrate packages away from "python setup.py test"
Date: Tue, 30 Jul 2024 20:54:48 +0000
Message-ID: <331159@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/331159
X-GitHub-Login: mweinelt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The latest setuptools release has removed support for running tests through `python setup.py test`. Packages that explicitly call that command will start failing after #331098.

Check how upstream runs tests in 2024, ideally you can migrate to `pytestCheckHook` or `unittestCheckHook` instead.

This change is scheduled for the next staging cycle, which I estimate to start in the next ten days..

- mypaint @jtojnar 
- pytrainer @dotlambda @rycee 
  - https://github.com/NixOS/nixpkgs/pull/331928
- python3Packages.apsw @gador 
  - https://github.com/NixOS/nixpkgs/pull/331098
- python3Packages.cron-descriptor @phaer
  - https://github.com/NixOS/nixpkgs/pull/331241
- python3Packages.f90nml @loicreynier 
  - https://github.com/NixOS/nixpkgs/pull/331897
- python3Packages.fipy @wd15
- python3Packages.pystray @jojosch
  - https://github.com/NixOS/nixpkgs/pull/331098
- python3Packages.python-nvd3 @ivan-tkatchev
  - https://github.com/NixOS/nixpkgs/pull/331903
- python3Packages.salmon-mail @jluttine 
- python3Packages.serpent @prusnak
  - https://github.com/NixOS/nixpkgs/pull/331098
- python3Packages.sqlalchemy-migrate @SuperSandro2000 @anthonyroussel @makefu 
  - #330855

---
GitHub: https://github.com/NixOS/nixpkgs/issues/331159
