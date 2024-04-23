From: "katexochen" <katexochen@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Build failure: python311Packages.python-novaclient
Date: Tue, 23 Apr 2024 10:10:56 +0000
Message-ID: <306246@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/306246
X-GitHub-Login: katexochen
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Steps To Reproduce

Steps to reproduce the behavior:
1. git checkout 06fc87533759bb6243ca4114a1edd7f7d8068396
2. nix build .#python311Packages.python-novaclient

### Build log
```
novaclient.tests.unit.test_shell.ParserTest.test_not_really_ambiguous_option
----------------------------------------------------------------------------

Captured traceback:
~~~~~~~~~~~~~~~~~~~
    Traceback (most recent call last):

      File "/build/python-novaclient-18.6.0/novaclient/tests/unit/test_shell.py", line 351, in test_not_really_ambiguous_o>
    args = self.parser.parse_args(['--tic'])
           ^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^

      File "/nix/store/glfr70gi7hfaj50mwj2431p8bg60fhqw-python3-3.11.9/lib/python3.11/argparse.py", line 1874, in parse_ar>
    args, argv = self.parse_known_args(args, namespace)
                 ^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^

      File "/nix/store/glfr70gi7hfaj50mwj2431p8bg60fhqw-python3-3.11.9/lib/python3.11/argparse.py", line 1907, in parse_kn>
    namespace, args = self._parse_known_args(args, namespace)
                      ^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^

      File "/nix/store/glfr70gi7hfaj50mwj2431p8bg60fhqw-python3-3.11.9/lib/python3.11/argparse.py", line 1950, in _parse_k>
    option_tuple = self._parse_optional(arg_string)
                   ^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^

      File "/nix/store/glfr70gi7hfaj50mwj2431p8bg60fhqw-python3-3.11.9/lib/python3.11/argparse.py", line 2269, in _parse_o>
    option_tuples = self._get_option_tuples(arg_string)
                    ^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^

      File "/build/python-novaclient-18.6.0/novaclient/shell.py", line 235, in _get_option_tuples
    normalizeds = [option.replace('_', '-')
                  ^^^^^^^^^^^^^^^^^^^^^^^^^

      File "/build/python-novaclient-18.6.0/novaclient/shell.py", line 236, in <listcomp>
    for action, option, value in option_tuples]
        ^^^^^^^^^^^^^^^^^^^^^

    ValueError: too many values to unpack (expected 3)
```
full log: https://gist.github.com/katexochen/541641c9e99ca5d76cc4dada3351a9e0

### Notify maintainers

@SuperSandro2000

### Metadata

Please run `nix-shell -p nix-info --run "nix-info -m"` and paste the result.
```console
[user@system:~]$ nix-shell -p nix-info --run "nix-info -m"
 - system: `"x86_64-linux"`
 - host os: `Linux 6.8.5, NixOS, 24.05 (Uakari), 24.05.20240412.cfd6b5f`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.18.2`
 - nixpkgs: `/nix/store/yy5l09gfsagkv8rswblknmsjc2gyr20d-source`
```
---

Add a :+1: [reaction] to [issues you find important].

[reaction]: https://github.blog/2016-03-10-add-reactions-to-pull-requests-issues-and-comments/
[issues you find important]: https://github.com/NixOS/nixpkgs/issues?q=is%3Aissue+is%3Aopen+sort%3Areactions-%2B1-desc

---
GitHub: https://github.com/NixOS/nixpkgs/issues/306246
