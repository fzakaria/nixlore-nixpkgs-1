From: "spiage" <spiage@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Build failure: system configuration with xserver (after system's python version bump to 3.12?)
Date: Sat, 06 Jul 2024 15:55:23 +0000
Message-ID: <325070@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/325070
X-GitHub-Login: spiage
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Hi!

I'm trying to build master branch after today's python version bump

Steps to reproduce the behavior:
1. First error was "nose-1.3.7 not supported for interpreter python3.12" while nixos-rebuild derivation compilation
2. I found that neofetch was the source of this issue and just commented it
3. Than I fix the broken local cache ('error: cached failure of attribute' for my system)
4. Than I got this 

```
note: keeping build directory '/tmp/nix-build-python3.12-afdko-4.0.1.drv-9/build'
error: builder for '/nix/store/83awyfnpzp0aymc0bmklkfz0qslzdn0d-python3.12-afdko-4.0.1.drv' failed with exit code 1;
       last 10 log lines:
       >
       > -- Docs: https://docs.pytest.org/en/stable/how-to/capture-warnings.html
       > =========================== short test summary info ============================
       > FAILED tests/proofpdf_test.py::test_glyphs_2_7[waterfallplot-font.otf] - AssertionError: assert False
       > FAILED tests/proofpdf_test.py::test_hinting_data[waterfallplot-font_noHints.otf] - AssertionError: assert False
       > FAILED tests/proofpdf_test.py::test_hinting_data[waterfallplot-font_noStems.otf] - AssertionError: assert False
       > FAILED tests/proofpdf_test.py::test_waterfallplot[SourceSansPro-Black] - AssertionError: assert False
       > FAILED tests/proofpdf_test.py::test_waterfallplot[SourceSansPro-BlackIt] - AssertionError: assert False
       > = 5 failed, 1446 passed, 6 skipped, 90 deselected, 8 xfailed, 1949 warnings in 87.42s (0:01:27) =
       > /nix/store/5r0df66ikad3xw06azlqvswcvncll8wa-stdenv-linux/setup: line 1641: pop_var_context: head of shell_variables not a function context
       For full logs, run 'nix log /nix/store/83awyfnpzp0aymc0bmklkfz0qslzdn0d-python3.12-afdko-4.0.1.drv'.
error: 1 dependencies of derivation '/nix/store/5qvnrdv6z32x354qmnfnff1yybl19iv1-python3.12-nototools-0.2.20.drv' failed to build
error: 2 dependencies of derivation '/nix/store/1zcmzqjcq2zhvr0jxjs1z06qrjw2zd5l-python3-3.12.4-env.drv' failed to build
error: 1 dependencies of derivation '/nix/store/k0h0bnhdknv53k5sj77k5br5j97fy0iy-noto-fonts-color-emoji-2.042.drv' failed to build
error: 1 dependencies of derivation '/nix/store/g03z5jkjkpm1jd2hkizmmk1mp4j28pwn-fc-cache.drv' failed to build
error: 1 dependencies of derivation '/nix/store/vsh3m2g7gnlcy6y02nfm2in50kyyjj4n-xserver.conf.drv' failed to build
```

and I create overlay to skip tests:

```
  nixpkgs.overlays = [ (final: prev: {
    pythonPackagesExtensions = prev.pythonPackagesExtensions ++ [ (pyfinal: pyprev: {
      afdko = pyprev.websockets.overridePythonAttrs (oldAttrs: {
        doCheck = false;
        doInstallCheck = false;
        dontCheck = true;
      });
    }) ];
  }) ];
```

5. I removed (commented) all fonts-related option in my config I found, and now I stoped with

```
building the system configuration...
error: builder for '/nix/store/npkk5144ab2b887x6ljf2q28abx78jhj-noto-fonts-color-emoji-2.042.drv' failed with exit code 2;
       last 10 log lines:
       > coverage: missing combining sequence 1fa89 (('E16.0 harp', 16.0, b'Basic_Emoji'))
       > coverage: missing combining sequence 1fa8f (('E16.0 shovel', 16.0, b'Basic_Emoji'))
       > coverage: missing combining sequence 1fabe (('E16.0 leafless tree', 16.0, b'Basic_Emoji'))
       > coverage: missing combining sequence 1fac6 (('E16.0 fingerprint', 16.0, b'Basic_Emoji'))
       > coverage: missing combining sequence 1fadc (('E16.0 root vegetable', 16.0, b'Basic_Emoji'))
       > coverage: missing combining sequence 1fadf (('E16.0 splatter', 16.0, b'Basic_Emoji'))
       > coverage: missing combining sequence 1fae9 (('E16.0 face with bags under eyes', 16.0, b'Basic_Emoji'))
       > Please fix the problems mentioned above or run: make BYPASS_SEQUENCE_CHECK='True'
       > make: *** [Makefile:233: check_sequence] Error 1
       > make: *** Waiting for unfinished jobs....
       For full logs, run 'nix log /nix/store/npkk5144ab2b887x6ljf2q28abx78jhj-noto-fonts-color-emoji-2.042.drv'.
error: 1 dependencies of derivation '/nix/store/42vxl2h55dv8k7cb5qvp22bz2gk474gw-fc-00-nixos-cache.conf.drv' failed to build
error: 1 dependencies of derivation '/nix/store/wqi1q7xm4rbhznlgvcnlxkshk76pqnn1-xserver.conf.drv' failed to build
error: 1 dependencies of derivation '/nix/store/gvxl7s945zcx60xa5zdkzj047gnx1c07-fontconfig-conf.drv' failed to build
error: 1 dependencies of derivation '/nix/store/s3d0jqvkh0x1f8404c03li287nidiwxw-xserver-wrapper.drv' failed to build
error: 1 dependencies of derivation '/nix/store/p0d2fl528v017cb5j6zwf3ha0iwyqyxk-fontconfig-etc.drv' failed to build
error: 1 dependencies of derivation '/nix/store/df29yp49id1pbwy4zqvvfckarm9g1laa-etc.drv' failed to build
error: 1 dependencies of derivation '/nix/store/yh0zjm99llw5dz1hb611m31x293idxrb-nixos-system-a7-24.11.20240706.5df4c3a.drv' failed to build
```

### Metadata

Please run `nix-shell -p nix-info --run "nix-info -m"` and paste the result.

```console
❯ nix-shell -p nix-info --run "nix-info -m"
 - system: `"x86_64-linux"`
 - host os: `Linux 6.9.8, NixOS, 24.11 (Vicuna), 24.11.20240706.5041afc`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.18.4`
 - channels(root): `""`
 - nixpkgs: `/nix/store/pb7v814fcd00djaibi1f93ff4w1k2bv1-source`
```

---

---
GitHub: https://github.com/NixOS/nixpkgs/issues/325070
