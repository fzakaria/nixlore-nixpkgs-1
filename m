From: "06kellyjac" <06kellyjac@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] semgrep{,-core}: 1.74.0 -> 1.104.0
Date: Wed, 04 Dec 2024 16:20:39 +0000
Message-ID: <355763.r2479255605@nixpkgs.nixlore.dev>
In-Reply-To: <355763@nixpkgs.nixlore.dev>
References: <355763@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/355763#pullrequestreview-2479255605
X-GitHub-Login: 06kellyjac
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Changes requested.

```
[nix-shell:~/.cache/nixpkgs-review/pr-355763]$ semgrep scan --metrics=off --config 'r/generic.unicode.security.bidi.contains-bidirectional-characters'

┌──── ○○○ ────┐
│ Semgrep CLI │
└─────────────┘

Traceback (most recent call last):
  File "/nix/store/2dv3sdczmkg6wjkn5ama5lgzrzhvj22v-python3.11-semgrep-1.96.0/bin/.pysemgrep-wrapped", line 9, in <module>
    sys.exit(main())
             ^^^^^^
  File "/nix/store/4h5y43skn5ra645n818176zdqs17c0b4-python3.12-semgrep-1.96.0/lib/python3.12/site-packages/semgrep/console_scripts/pysemgrep.py", line 52, in main
    sys.exit(semgrep.main.main())
             ^^^^^^^^^^^^^^^^^^^
  File "/nix/store/4h5y43skn5ra645n818176zdqs17c0b4-python3.12-semgrep-1.96.0/lib/python3.12/site-packages/semgrep/main.py", line 115, in main
    from semgrep.cli import cli
  File "/nix/store/4h5y43skn5ra645n818176zdqs17c0b4-python3.12-semgrep-1.96.0/lib/python3.12/site-packages/semgrep/cli.py", line 5, in <module>
    from semgrep.commands.ci import ci
  File "/nix/store/4h5y43skn5ra645n818176zdqs17c0b4-python3.12-semgrep-1.96.0/lib/python3.12/site-packages/semgrep/commands/ci.py", line 21, in <module>
    import semgrep.app.auth as auth
  File "/nix/store/4h5y43skn5ra645n818176zdqs17c0b4-python3.12-semgrep-1.96.0/lib/python3.12/site-packages/semgrep/app/auth.py", line 8, in <module>
    from semgrep.state import get_state
  File "/nix/store/4h5y43skn5ra645n818176zdqs17c0b4-python3.12-semgrep-1.96.0/lib/python3.12/site-packages/semgrep/state.py", line 13, in <module>
    from semgrep.metrics import Metrics
  File "/nix/store/4h5y43skn5ra645n818176zdqs17c0b4-python3.12-semgrep-1.96.0/lib/python3.12/site-packages/semgrep/metrics.py", line 36, in <module>
    from semgrep.rule import Rule
  File "/nix/store/4h5y43skn5ra645n818176zdqs17c0b4-python3.12-semgrep-1.96.0/lib/python3.12/site-packages/semgrep/rule.py", line 17, in <module>
    from semgrep.rule_lang import EmptySpan
  File "/nix/store/4h5y43skn5ra645n818176zdqs17c0b4-python3.12-semgrep-1.96.0/lib/python3.12/site-packages/semgrep/rule_lang.py", line 19, in <module>
    import jsonschema.exceptions
  File "/nix/store/pw8i005sif9wi9v539x7hlyll9f0ykcn-python3.12-jsonschema-4.23.0/lib/python3.12/site-packages/jsonschema/__init__.py", line 13, in <module>
    from jsonschema._format import FormatChecker
  File "/nix/store/pw8i005sif9wi9v539x7hlyll9f0ykcn-python3.12-jsonschema-4.23.0/lib/python3.12/site-packages/jsonschema/_format.py", line 11, in <module>
    from jsonschema.exceptions import FormatError
  File "/nix/store/pw8i005sif9wi9v539x7hlyll9f0ykcn-python3.12-jsonschema-4.23.0/lib/python3.12/site-packages/jsonschema/exceptions.py", line 15, in <module>
    from referencing.exceptions import Unresolvable as _Unresolvable
  File "/nix/store/qh6pxc98061rqx2v6rs057s6c5dbcw4q-python3.12-referencing-0.35.1/lib/python3.12/site-packages/referencing/__init__.py", line 5, in <module>
    from referencing._core import Anchor, Registry, Resource, Specification
  File "/nix/store/qh6pxc98061rqx2v6rs057s6c5dbcw4q-python3.12-referencing-0.35.1/lib/python3.12/site-packages/referencing/_core.py", line 9, in <module>
    from rpds import HashTrieMap, HashTrieSet, List
  File "/nix/store/qbpa6qshrwiljpqszmf4ppv0zbnjfhyk-python3.12-rpds-py-0.18.1/lib/python3.12/site-packages/rpds/__init__.py", line 1, in <module>
    from .rpds import *
ModuleNotFoundError: No module named 'rpds.rpds'
```
Do we need to add `rpds-py`?

---

Edit: ah it's `rpds-py` which is broken based on the stack trace

cc: @fabaff
