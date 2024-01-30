From: "mfrischknecht" <mfrischknecht@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Build failure: `python311Packages.jq`
Date: Tue, 30 Jan 2024 19:09:04 +0000
Message-ID: <285051@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/285051
X-GitHub-Login: mfrischknecht
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

`python311Packages.jq` fails to build, also breaking the build of `changedetection-io`

### Steps To Reproduce

Steps to reproduce the behavior:
1. `nix-build -A pkgs.python311Packages.jq` on `release-23.11`

### Build log

After successfully building (see [here](https://hydra.nixos.org/build/246891248/nixlog/1) for an example of the entire log):
```
Executing pytestCheckPhase
============================= test session starts ==============================
platform linux -- Python 3.11.6, pytest-7.4.3, pluggy-1.3.0
rootdir: /build/source
configfile: tox.ini
collected 65 items

tests/jq_old_tests.py ...............                                    [ 23%]
tests/jq_tests.py ......................................F...........     [100%]

=================================== FAILURES ===================================
_ TestJvToPython.test_given_json_text_then_strings_containing_null_characters_are_preserved _

self = <tests.jq_tests.TestJvToPython object at 0x7ffff6807210>

    def test_given_json_text_then_strings_containing_null_characters_are_preserved(self):
        program = jq.compile(".")

>       result = program.input(text='"a\x00b"').first()

tests/jq_tests.py:322:
_ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _
jq.pyx:316: in jq._ProgramWithInput.first
    return next(_iter(self))
jq.pyx:348: in jq._ResultIterator.__next__
    self._ready_next_input()
jq.pyx:378: in jq._ResultIterator._ready_next_input
    value = self._parse_next_input()
_ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _

>   raise ValueError(u"parse error: " + message)
E   ValueError: parse error: Invalid string: control characters from U+0000 through U+001F must be escaped at line 1, column 5

jq.pyx:391: ValueError
=========================== short test summary info ============================
FAILED tests/jq_tests.py::TestJvToPython::test_given_json_text_then_strings_containing_null_characters_are_preserved - ValueError: parse error: Invalid string: control characters from U+0000 thr...
========================= 1 failed, 64 passed in 0.46s =========================
/nix/store/kv5wkk7xgc8paw9azshzlmxraffqcg0i-stdenv-linux/setup: line 1549: pop_var_context: head of shell_variables not a function context
error: builder for '/nix/store/lfj1q9pp4cl7gp3nqif9skhyi2ynks33-python3.11-jq-1.5.0.drv' failed with exit code 1;
       last 10 log lines:
       > _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _
       >
       > >   raise ValueError(u"parse error: " + message)
       > E   ValueError: parse error: Invalid string: control characters from U+0000 through U+001F must be escaped at line 1, column 5
       >
       > jq.pyx:391: ValueError
       > =========================== short test summary info ============================
       > FAILED tests/jq_tests.py::TestJvToPython::test_given_json_text_then_strings_containing_null_characters_are_preserved - ValueError: parse error: Invalid string: control characters from U+0000 thr...
       > ========================= 1 failed, 64 passed in 0.46s =========================
       > /nix/store/kv5wkk7xgc8paw9azshzlmxraffqcg0i-stdenv-linux/setup: line 1549: pop_var_context: head of shell_variables not a function context
       For full logs, run 'nix log /nix/store/lfj1q9pp4cl7gp3nqif9skhyi2ynks33-python3.11-jq-1.5.0.drv'.
```
### Additional context

This broken build also breaks the build of `changedetection-io`.

### Notify maintainers

Maintainer: @benley
Last change: @ncfavier

### Metadata

Please run `nix-shell -p nix-info --run "nix-info -m"` and paste the result.
```console
[user@system:~]$ nix-shell -p nix-info --run "nix-info -m"
 - system: `"x86_64-linux"`
 - host os: `Linux 6.1.69, NixOS, 23.11 (Tapir), 23.11.2187.1d2703291de6`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.18.1`
 - channels(manuel): `""`
 - channels(root): `"home-manager-23.11.tar.gz, nixos-23.11-small"`
 - nixpkgs: `/nix/var/nix/profiles/per-user/root/channels/nixos`
```
---

Add a :+1: [reaction] to [issues you find important].

[reaction]: https://github.blog/2016-03-10-add-reactions-to-pull-requests-issues-and-comments/
[issues you find important]: https://github.com/NixOS/nixpkgs/issues?q=is%3Aissue+is%3Aopen+sort%3Areactions-%2B1-desc

---
GitHub: https://github.com/NixOS/nixpkgs/issues/285051
