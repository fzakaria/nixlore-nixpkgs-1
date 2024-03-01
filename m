From: "funkeleinhorn" <funkeleinhorn@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] ruff: 0.2.2 -> 0.3.0
Date: Fri, 01 Mar 2024 16:13:18 +0000
Message-ID: <292359.c1973468733@nixpkgs.nixlore.dev>
In-Reply-To: <292359@nixpkgs.nixlore.dev>
References: <292359@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/292359#issuecomment-1973468733
X-GitHub-Login: funkeleinhorn
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@dotlambda building python312Packages.xsdata fails for me on the current master on x86_darwin with the following error:

```
tests/formatter/test_do_format_code.py:151: AssertionError
=========================== short test summary info ============================
FAILED tests/test_docformatter.py::TestEndToEndPyproject::test_no_pre_summary_space_using_pyproject[arguments0-[tool.docformatter]\npre-summary-space = false\n-            class TestFoo():\n                """Docstring that should not have a pre-summary space."""\n            ] - assert '@@ -1,3 +1,2...           \n' == ''
FAILED tests/formatter/test_do_format_code.py::TestDoFormatCode::test_format_code_strip_blank_line_after_module_variable[args0] - assert '    CONST = ...r CONST."""\n' == '    CONST = ...NST."""\n    '
FAILED tests/formatter/test_do_format_code.py::TestDoFormatCode::test_format_code_class_docstring[args0] - assert '    class Te...        """\n' == '    class Te...    """\n    '
FAILED tests/formatter/test_do_format_code.py::TestDoFormatCode::test_format_code_strip_blank_line_after_class_variable[args0] - assert '    class Te...cstring."""\n' == '    class Te...ing."""\n    '
=================== 4 failed, 272 passed, 1 xfailed in 4.50s ===================
```

building python312Packages.xsdata on [1c37aef](https://github.com/NixOS/nixpkgs/commit/1c37aef70fa4c05c94e7ba916d3e09a8959a03c8) fails with the same test failures.
