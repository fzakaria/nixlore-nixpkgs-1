From: "sss123next" <sss123next@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Build failure: afdko
Date: Tue, 06 Feb 2024 06:33:09 +0000
Message-ID: <286661@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/286661
X-GitHub-Login: sss123next
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Steps To Reproduce

Steps to reproduce the behavior:
1. nixos-rebuild boot

### Build log
```
Rewriting #!/nix/store/rac8pxbi1vapwrlqzbrkycbyg521djzw-python3-3.11.6/bin/python3.11 to #!/nix/store/rac8pxbi1vapwrlqzbrkycbyg521djzw-python3-3.11.6
wrapping `/nix/store/m6f95vjvxqz875d8my4yk59y61mjd36i-python3.11-afdko-4.0.0/bin/ttxn'...
Executing pythonRemoveTestsDir
Finished executing pythonRemoveTestsDir
Running phase: installCheckPhase
no Makefile or custom installCheckPhase, doing nothing
Running phase: pythonCatchConflictsPhase
Running phase: pythonRemoveBinBytecodePhase
Running phase: pythonImportsCheckPhase
Executing pythonImportsCheckPhase
Running phase: pytestCheckPhase
Executing pytestCheckPhase
============================= test session starts ==============================
platform linux -- Python 3.11.6, pytest-7.4.3, pluggy-1.3.0
rootdir: /build/afdko-4.0.0
configfile: setup.cfg
collected 1553 items / 90 deselected / 1463 selected                           

building '/nix/store/iafax8hwqfbv09449kmv7gmb89r6ygw2-etc-man_db.conf.drv'...
tests/buildcff2vf_test.py ..........                                     [  0%]
tests/buildmasterotfs_test.py ...................                        [  1%]
tests/checkoutlinesufo_test.py .................                         [  3%]
tests/comparefamily_test.py ..                                           [  3%]
tests/convertfonttocid_test.py ....                                      [  3%]
tests/detype1_test.py ....                                               [  3%]
tests/differ_test.py ...............................                     [  5%]
tests/fdkutils_test.py ..........................F.ssss..........        [  8%]
tests/fontpdf_test.py ..                                                 [  8%]
tests/makeinstancesufo_test.py .................................         [ 11%]
tests/makeotf_test.py .................................................. [ 14%]
............................................................             [ 18%]
tests/makeotfexe_test.py ............................................... [ 21%]
...................................x.......x..........x................. [ 26%]
...............................xx...........x..xx....................... [ 31%]
........................................................................ [ 36%]
........................................................................ [ 41%]
........................................................................ [ 46%]
........                                                                 [ 47%]
tests/mergefonts_test.py ........                                        [ 47%]
tests/otc2otf_test.py ................                                   [ 48%]
tests/otf2otc_test.py ...............                                    [ 49%]
tests/otf2ttf_test.py ................                                   [ 50%]
tests/otfautohint_test.py .............................................. [ 53%]
........................................................................ [ 58%]
.................s.........s                                             [ 60%]
tests/proofpdf_test.py ............................................      [ 63%]
tests/rotatefont_test.py ..................                              [ 65%]
tests/runner_test.py ................                                    [ 66%]
tests/sfntdiff_test.py ................                                  [ 67%]
tests/sfntedit_test.py ...........                                       [ 68%]
tests/spot_test.py .............                                         [ 68%]
tests/ttfcomponentizer_test.py ....................                      [ 70%]
tests/ttfdecomponentizer_test.py .......                                 [ 70%]
tests/ttxn_test.py .............                                         [ 71%]
tests/tx_test.py ....................................................... [ 75%]
........................................................................ [ 80%]
........................................................................ [ 85%]
........................................................................ [ 90%]
........................................................................ [ 95%]
....................................................................     [ 99%]
tests/type1_test.py ....                                                 [100%]

=================================== FAILURES ===================================
____________________ test_runShellCmd_mac_linux[cmd2-True-] ____________________

cmd = ['type1', '-h'], shell = True, str_out = ''

    @mac_linux_only
    @pytest.mark.parametrize('cmd, shell, str_out', [
        ('type1 -h', True, f'usage: type1 [text [font]]{linesep}'),
        ('type1 -h', False, ''),  # fails on Windows
        (['type1', '-h'], True, ''),  # fails on Windows
        (['type1', '-h'], False, f'usage: type1 [text [font]]{linesep}'),
    ])
    def test_runShellCmd_mac_linux(cmd, shell, str_out):
>       assert runShellCmd(cmd, shell=shell) == str_out
E       AssertionError: assert 'tx: --- /bui...le2_macroman ' == ''
E         + tx: --- /build/tmpjeif5rfq/font.ufo
E         + tx: (cfw) unhinted <exclam>
E         + tx: (cfw) unhinted <A>
E         + tx: (cfw) unhinted <B>
E         + tx: (cfw) unhinted <C>
E         + tx: (cfw) unhinted <H>
E         + tx: (cfw) There are 43 additional reports of 'unhinted'....
E         
E         ...Full output truncated (16 lines hidden), use '-vv' to show

tests/fdkutils_test.py:104: AssertionError
=============================== warnings summary ===============================
../../nix/store/ljcqbah555qzaya1y2pd435xzh0rzinv-python3.11-fs-2.4.16/lib/python3.11/site-packages/fs/__init__.py:4
  /nix/store/ljcqbah555qzaya1y2pd435xzh0rzinv-python3.11-fs-2.4.16/lib/python3.11/site-packages/fs/__init__.py:4: DeprecationWarning: pkg_resources is deprecated as an API. See https://setuptools.pypa.io/en/latest/pkg_resources.html
    __import__("pkg_resources").declare_namespace(__name__)  # type: ignore

../../nix/store/ljcqbah555qzaya1y2pd435xzh0rzinv-python3.11-fs-2.4.16/lib/python3.11/site-packages/fs/__init__.py:4
  /nix/store/ljcqbah555qzaya1y2pd435xzh0rzinv-python3.11-fs-2.4.16/lib/python3.11/site-packages/fs/__init__.py:4: DeprecationWarning: Deprecated call to `pkg_resources.declare_namespace('fs')`.
  Implementing implicit namespace packages (as specified in PEP 420) is preferred to `pkg_resources.declare_namespace`. See https://setuptools.pypa.io/en/latest/references/keywords.html#keyword-namespace-packages
    __import__("pkg_resources").declare_namespace(__name__)  # type: ignore

../../nix/store/ljcqbah555qzaya1y2pd435xzh0rzinv-python3.11-fs-2.4.16/lib/python3.11/site-packages/fs/opener/__init__.py:6
  /nix/store/ljcqbah555qzaya1y2pd435xzh0rzinv-python3.11-fs-2.4.16/lib/python3.11/site-packages/fs/opener/__init__.py:6: DeprecationWarning: Deprecated call to `pkg_resources.declare_namespace('fs.opener')`.
  Implementing implicit namespace packages (as specified in PEP 420) is preferred to `pkg_resources.declare_namespace`. See https://setuptools.pypa.io/en/latest/references/keywords.html#keyword-namespace-packages
    __import__("pkg_resources").declare_namespace(__name__)  # type: ignore

../../nix/store/vwb4sdbqqxm3zmm34dxpiy3ql9pmkc25-python3.11-setuptools-68.2.2/lib/python3.11/site-packages/pkg_resources/__init__.py:2350
  /nix/store/vwb4sdbqqxm3zmm34dxpiy3ql9pmkc25-python3.11-setuptools-68.2.2/lib/python3.11/site-packages/pkg_resources/__init__.py:2350: DeprecationWarning: Deprecated call to `pkg_resources.declare_namespace('fs')`.
  Implementing implicit namespace packages (as specified in PEP 420) is preferred to `pkg_resources.declare_namespace`. See https://setuptools.pypa.io/en/latest/references/keywords.html#keyword-namespace-packages
    declare_namespace(parent)

-- Docs: https://docs.pytest.org/en/stable/how-to/capture-warnings.html
=========================== short test summary info ============================
FAILED tests/fdkutils_test.py::test_runShellCmd_mac_linux[cmd2-True-] - AssertionError: assert 'tx: --- /bui...le2_macroman ' == ''
= 1 failed, 1448 passed, 6 skipped, 90 deselected, 8 xfailed, 4 warnings in 147.58s (0:02:27) =
/nix/store/kv5wkk7xgc8paw9azshzlmxraffqcg0i-stdenv-linux/setup: line 1549: pop_var_context: head of shell_variables not a function context
error: builder for '/nix/store/wqckqlhr3w0v61zhc3mi6q9bv5nx9qi9-python3.11-afdko-4.0.0.drv' failed with exit code 1
error: 1 dependencies of derivation '/nix/store/3qh7yghpgc4a2g138s5j82ahl1lyfgyi-python3.11-nototools-0.2.17.drv' failed to build
error: 2 dependencies of derivation '/nix/store/075f4r4hn353bwpgy074nwaxc9r08wgm-python3-3.11.6-env.drv' failed to build
error: 1 dependencies of derivation '/nix/store/fzw7v04sp2pix01vgkcki8gsahjsa3vm-noto-fonts-emoji-2.038.drv' failed to build
error: 1 dependencies of derivation '/nix/store/g5x4qhj0yil8fdpyiilzv7hr3yw4mjnh-fc-cache.drv' failed to build
error: 1 dependencies of derivation '/nix/store/ydx1kpb3fn08qh2rmn8qv6lchbkkyjqm-xserver.conf.drv' failed to build
error: 2 dependencies of derivation '/nix/store/1vv16sd2d91fgzwfmgzchk7k8ijyhs3l-fc-00-nixos-cache.conf.drv' failed to build
error: 1 dependencies of derivation '/nix/store/qqjnmlpbbhlr1gqngilsj7bbil2r1q51-xserverrc.drv' failed to build
error: 1 dependencies of derivation '/nix/store/bg3kbc23jb2n3ljhds8q6xfm1aqa4wnn-fontconfig-conf.drv' failed to build
error: 1 dependencies of derivation '/nix/store/mirj6w19bww7icxa5lvwnla9mn1nqp1d-fontconfig-etc.drv' failed to build
error: 3 dependencies of derivation '/nix/store/7iixij8d925l78mb6aggj4mi0v1nka3i-etc.drv' failed to build
error: 1 dependencies of derivation '/nix/store/baiimz6f2ricx3bfnapidbwm3m52zm9g-nixos-system-sss-desktop-23.11.4030.9f2ee8c91ac4.drv' failed to build
```
### Additional context

Add any other context about the problem here.

### Notify maintainers

### Metadata

Please run `nix-shell -p nix-info --run "nix-info -m"` and paste the result.
```console
nix-shell -p nix-info --run "nix-info -m"
 - system: `"x86_64-linux"`
 - host os: `Linux 6.7.3, NixOS, 24.05 (Uakari), 24.05pre579369.79a13f1437e1`
 - multi-user?: `yes`
 - sandbox: `relaxed`
 - version: `nix-env (Nix) 2.18.1`
 - channels(root): `"alien, android-nixpkgs, nixgl, nixos-23.11, nixpkgs1809-18.09-small, nixpkgs2003-20.03-small, nixpkgs2009-20.09-small, nixpkgs2105-21.05-small, nixpkgs2111-21.11-small, nixpkgs2205-22.05-small, nixpkgs2211-22.11-small, nixpkgs2305-23.05-small, nixpkgs2311-23.11-small, nixpkgsmaster, nixpkgsunstable, nur"`
 - channels(sss): `""`
 - nixpkgs: `/nix/var/nix/profiles/per-user/root/channels/nixos````

---

Add a :+1: [reaction] to [issues you find important].

[reaction]: https://github.blog/2016-03-10-add-reactions-to-pull-requests-issues-and-comments/
[issues you find important]: https://github.com/NixOS/nixpkgs/issues?q=is%3Aissue+is%3Aopen+sort%3Areactions-%2B1-desc

---
GitHub: https://github.com/NixOS/nixpkgs/issues/286661
