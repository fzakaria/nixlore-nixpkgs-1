From: "cor" <cor@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: =?utf-8?q?Re:_Update_Request:_aider-chat_v0.74.1_=E2=86=92_v0.75.1?=
Date: Fri, 28 Feb 2025 11:20:39 +0000
Message-ID: <385773.c2690394288@nixpkgs.nixlore.dev>
In-Reply-To: <385773@nixpkgs.nixlore.dev>
References: <385773@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/385773#issuecomment-2690394288
X-GitHub-Login: cor
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This update is especially relevant because it adds support for the state of the art **Sonnet 3.7** model.

I attempted to update it here: https://github.com/cor/nixpkgs/commit/372f9a2805aab08cd4f1314c9cc118a2c5a8a6c6, but when running `nix build .#aider-chat -L` I get the following error for which I don't know how to fix it:
```
python3.12-aider-chat> Executing pytestCheckPhase
python3.12-aider-chat> pytest flags: -m pytest -k not\ test_urls\ and\ not\ test_get_commit_message_with_custom_prompt\ and\ not\ test_get_commit_message\ and\ not\ test_browser_flag_imports_streamlit\ and\ not\ test_simple_send_with_retries\ and\ not\ test_main_exit_calls_version_check\ and\ not\ test_simple_send_non_retryable_error --ignore-glob=tests/scrape/test_scrape.py --ignore-glob=tests/help/test_help.py
python3.12-aider-chat> ============================= test session starts ==============================
python3.12-aider-chat> platform linux -- Python 3.12.9, pytest-8.3.4, pluggy-1.5.0
python3.12-aider-chat> rootdir: /build/source
python3.12-aider-chat> configfile: pytest.ini
python3.12-aider-chat> testpaths: tests/basic, tests/help, tests/browser, tests/scrape
python3.12-aider-chat> plugins: anyio-4.8.0, typeguard-4.4.1
python3.12-aider-chat> collected 113 items / 12 errors / 8 deselected / 105 selected
python3.12-aider-chat> ==================================== ERRORS ====================================
python3.12-aider-chat> __________________ ERROR collecting tests/basic/test_coder.py __________________
python3.12-aider-chat> ImportError while importing test module '/build/source/tests/basic/test_coder.py'.
python3.12-aider-chat> Hint: make sure your test modules/packages have valid Python names.
python3.12-aider-chat> Traceback:
python3.12-aider-chat> /nix/store/bm0zc89iq0aml2afkqq5j7sy0ax7cwp6-python3-3.12.9/lib/python3.12/importlib/__init__.py:90: in import_module
python3.12-aider-chat>     return _bootstrap._gcd_import(name[level:], package, level)
python3.12-aider-chat> tests/basic/test_coder.py:9: in <module>
python3.12-aider-chat>     from aider.coders import Coder
python3.12-aider-chat> aider/coders/__init__.py:1: in <module>
python3.12-aider-chat>     from .architect_coder import ArchitectCoder
python3.12-aider-chat> aider/coders/architect_coder.py:2: in <module>
python3.12-aider-chat>     from .ask_coder import AskCoder
python3.12-aider-chat> aider/coders/ask_coder.py:2: in <module>
python3.12-aider-chat>     from .base_coder import Coder
python3.12-aider-chat> aider/coders/base_coder.py:28: in <module>
python3.12-aider-chat>     from aider.linter import Linter
python3.12-aider-chat> aider/linter.py:11: in <module>
python3.12-aider-chat>     from grep_ast.tsl import get_parser  # noqa: E402
python3.12-aider-chat> E   ModuleNotFoundError: No module named 'grep_ast.tsl'
```
