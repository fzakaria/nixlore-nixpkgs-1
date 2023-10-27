From: "bcdarwin" <bcdarwin@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: python31xPackages.polars is broken
Date: Fri, 27 Oct 2023 14:44:00 +0000
Message-ID: <263799@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/263799
X-GitHub-Login: bcdarwin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Describe the bug

The `python31xPackages.polars` are completely broken [update: on x86 NixOS/non-NixOS Linux, no idea about aarch64 or Darwin] seemingly due to some sort of shared library issue.  Unfortunately the tests aren't enabled so they didn't catch this.

According to `git bisect`, this breakage occured in 799fff889b1e8058ea392f93400fbbb8923edc86 from PR #243324.

@happysalada

### Steps To Reproduce

Already very suspicious:
```
$ nix-shell -I nixpkgs=~/nixpkgs -p 'python310.withPackages(ps: with ps; [ polars ])' --pure --command 'python3 -c "import polars as pl"'
/nix/store/pfk7rv72dx8cgdh8qn19x308pbaj3qv5-python3-3.10.12-env/lib/python3.10/site-packages/polars/utils/build_info.py:5: UserWarning: polars binary missing!
  from polars.utils.polars_version import get_polars_version
```
Total breakage:
```
$ nix-shell -I nixpkgs=~/nixpkgs -p 'python310.withPackages(ps: with ps; [ polars ])' --pure --command 'python3 -c "import polars as pl; pl.read_csv(\"/tmp/existent-or-nonexistent.csv\")"'
/nix/store/pfk7rv72dx8cgdh8qn19x308pbaj3qv5-python3-3.10.12-env/lib/python3.10/site-packages/polars/utils/build_info.py:5: UserWarning: polars binary missing!
  from polars.utils.polars_version import get_polars_version
Traceback (most recent call last):
  File "<string>", line 1, in <module>
  File "/nix/store/pfk7rv72dx8cgdh8qn19x308pbaj3qv5-python3-3.10.12-env/lib/python3.10/site-packages/polars/io/csv/functions.py", line 354, in read_csv
    df = pl.DataFrame._read_csv(
  File "/nix/store/pfk7rv72dx8cgdh8qn19x308pbaj3qv5-python3-3.10.12-env/lib/python3.10/site-packages/polars/dataframe/frame.py", line 766, in _read_csv
    self._df = PyDataFrame.read_csv(
NameError: name 'PyDataFrame' is not defined. Did you mean: 'DataFrame'?
```
(and the same with Python 3.11)

---
GitHub: https://github.com/NixOS/nixpkgs/issues/263799
