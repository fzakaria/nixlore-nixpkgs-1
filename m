From: "GaetanLepage" <GaetanLepage@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python311Packages.python-lsp-ruff: 1.6.0 -> 2.0.0
Date: Mon, 27 Nov 2023 10:03:55 +0000
Message-ID: <270201.c1827520774@nixpkgs.nixlore.dev>
In-Reply-To: <270201@nixpkgs.nixlore.dev>
References: <270201@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/270201#issuecomment-1827520774
X-GitHub-Login: GaetanLepage
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

# Venv setup (after force-setting the `ruff check` command to be the same as in the nix derivation)

```
galepage in 🌐 alya in python-lsp-ruff (a4fac02) [!?] is 📦 v2.0.0  3.11.6  took 11s 
✦ ❮ ./venv/bin/pytest -s tests/test_code_actions.py::test_ruff_code_actions 
================================================================================ test session starts =================================================================================
platform linux -- Python 3.10.12, pytest-7.4.3, pluggy-1.3.0
rootdir: /local_scratch/galepage/temp/python-lsp-ruff
configfile: pyproject.toml
collected 1 item                                                                                                                                                                     

tests/test_code_actions.py --------------------
RUFF COMMAND: /nix/store/gqywxi5nkfl31ag1832v1nbghmy7ccrj-ruff-0.1.6/bin/ruff --quiet --exit-zero --output-format=json --extension=ipynb:python --no-fix --force-exclude --stdin-filename=/tmp/pytest-of-galepage/pytest-31/test_ruff_code_actions0/tmp9my0467t --unsafe-fixes --select=F -- -

DOCUMENT sent to stdin: b'\nimport os\ndef f():\n    a = 2\n'

STDOUT: b'[\n  {\n    "cell": null,\n    "code": "F401",\n    "end_location": {\n      "column": 10,\n      "row": 2\n    },\n    "filename": "/tmp/pytest-of-galepage/pytest-31/test_ruff_code_actions0/tmp9my0467t",\n    "fix": {\n      "applicability": "safe",\n      "edits": [\n        {\n          "content": "",\n          "end_location": {\n            "column": 1,\n            "row": 3\n          },\n          "location": {\n            "column": 1,\n            "row": 2\n          }\n        }\n      ],\n      "message": "Remove unused import: `os`"\n    },\n    "location": {\n      "column": 8,\n      "row": 2\n    },\n    "message": "`os` imported but unused",\n    "noqa_row": 2,\n    "url": "https://docs.astral.sh/ruff/rules/unused-import"\n  },\n  {\n    "cell": null,\n    "code": "F841",\n    "end_location": {\n      "column": 6,\n      "row": 4\n    },\n    "filename": "/tmp/pytest-of-galepage/pytest-31/test_ruff_code_actions0/tmp9my0467t",\n    "fix": {\n      "applicability": "unsafe",\n      "edits": [\n        {\n          "content": "pass",\n          "end_location": {\n            "column": 10,\n            "row": 4\n          },\n          "location": {\n            "column": 5,\n            "row": 4\n          }\n        }\n      ],\n      "message": "Remove assignment to unused variable `a`"\n    },\n    "location": {\n      "column": 5,\n      "row": 4\n    },\n    "message": "Local variable `a` is assigned to but never used",\n    "noqa_row": 4,\n    "url": "https://docs.astral.sh/ruff/rules/unused-variable"\n  }\n]'
--------------------
```

# Nix derivation
```
Executing pytestCheckPhase
============================= test session starts ==============================
platform linux -- Python 3.11.6, pytest-7.4.3, pluggy-1.3.0
rootdir: /build/python-lsp-ruff
configfile: pyproject.toml
collecting ... ^Mcollected 1 item                                                               

tests/test_code_actions.py --------------------
RUFF COMMAND: /nix/store/gqywxi5nkfl31ag1832v1nbghmy7ccrj-ruff-0.1.6/bin/ruff --quiet --exit-zero --output-format=json --extension=ipynb:python --no-fix --force-exclude --stdin-filename=/build/pytest-of-nixbld/pytest-0/test_ruff_code_actions0/tmp6mtv_11l --unsafe-fixes --select=F -- -

DOCUMENT sent to stdin: b'\nimport os\ndef f():\n    a = 2\n'

STDOUT: b'[]'
--------------------
```
