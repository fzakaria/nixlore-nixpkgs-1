From: "KiaraGrouwstra" <KiaraGrouwstra@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Build failure: csvkit
Date: Mon, 15 Jan 2024 14:30:16 +0000
Message-ID: <281150@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/281150
X-GitHub-Login: KiaraGrouwstra
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Steps To Reproduce

Steps to reproduce the behavior:

1. build *csvkit*

### Build log
```
error: builder for '/nix/store/df1rmavv09n80a0dixq4w9ciqrbsk85g-python3.11-agate-1.7.1.drv' failed with exit code 1;
       last 10 log lines:
       > ----------------------------------------------------------------------
       > Traceback (most recent call last):
       >   File "/build/source/tests/test_type_tester.py", line 217, in test_types_number_locale
       >     self.assertIsInstance(inferred[0], Number)
       > AssertionError: <agate.data_types.text.Text object at 0x7fffe4ccfc90> is not an instance of <class 'agate.data_types.number.Number'>
       >
       > ----------------------------------------------------------------------
       > Ran 460 tests in 4.224s
       >
       > FAILED (SKIP=1, errors=1, failures=1)
       For full logs, run 'nix log /nix/store/df1rmavv09n80a0dixq4w9ciqrbsk85g-python3.11-agate-1.7.1.drv'.
error: 1 dependencies of derivation '/nix/store/1kj6c7pbav2axdyk8ljf338g4805b431-csvkit-1.1.1.drv' failed to build
```
### Additional context

This was on an update yesterday to `nixpkgs-unstable`.

### Notify maintainers

@vrthra

### Metadata

Please run `nix-shell -p nix-info --run "nix-info -m"` and paste the result.
```console
[user@system:~]$ nix-shell -p nix-info --run "nix-info -m"
 - system: `"x86_64-linux"`
 - host os: `Linux 6.6.8-zen1, NixOS, 24.05 (Uakari), 24.05.20240114.dd5621d`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.18.1`
 - channels(kiara): `"home-manager"`
 - channels(root): `""`
 - nixpkgs: `/nix/store/mkj2la46j2lp83rx0mgwz2awi8l6m1wp-source`
```

---
GitHub: https://github.com/NixOS/nixpkgs/issues/281150
