From: "GaetanLepage" <GaetanLepage@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] python3Packages.lxml-html-clean: skip failing tests; python3Packages.trafilatura: skip failing tests, cleanup; python3Packages.html-sanitizer: skip failing test
Date: Wed, 25 Jun 2025 07:16:48 +0000
Message-ID: <419713.c3003653250@nixpkgs.nixlore.dev>
In-Reply-To: <419713@nixpkgs.nixlore.dev>
References: <419713@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/419713#issuecomment-3003653250
X-GitHub-Login: GaetanLepage
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## `nixpkgs-review` result

Generated using [`nixpkgs-review`](https://github.com/Mic92/nixpkgs-review).

Command: `nixpkgs-review pr 419713`
Commit: `20c70d08afca742ebf17d1854d9e81db9b0869ab`

---
### `x86_64-linux`

  :x: 9 packages failed to build:

- python312Packages.html-sanitizer
- python312Packages.html-sanitizer.dist
- python312Packages.trafilatura
- python312Packages.trafilatura.dist
- python313Packages.html-sanitizer
- python313Packages.html-sanitizer.dist
- python313Packages.trafilatura
- python313Packages.trafilatura.dist
- tandoor-recipes

  :white_check_mark: 56 packages built:

- archivy
- archivy.dist
- changedetection-io
- changedetection-io.dist
- gnome-feeds
- mealie
- mealie.dist
- mediagoblin
- mediagoblin.dist
- newelle
- odoo
- odoo.dist
- odoo16
- odoo16.dist
- odoo17
- odoo17.dist
- offpunk
- offpunk.dist
- open-web-calendar
- open-web-calendar.dist
- python312Packages.extruct
- python312Packages.extruct.dist
- python312Packages.html-text
- python312Packages.html-text.dist
- python312Packages.justext
- python312Packages.justext.dist
- python312Packages.lxml-html-clean
- python312Packages.lxml-html-clean.dist
- python312Packages.newspaper3k
- python312Packages.newspaper3k.dist
- python312Packages.pywebcopy
- python312Packages.pywebcopy.dist
- python312Packages.readability-lxml
- python312Packages.readability-lxml.dist
- python312Packages.recipe-scrapers
- python312Packages.recipe-scrapers.dist
- python313Packages.extruct
- python313Packages.extruct.dist
- python313Packages.html-text
- python313Packages.html-text.dist
- python313Packages.justext
- python313Packages.justext.dist
- python313Packages.lxml-html-clean
- python313Packages.lxml-html-clean.dist
- python313Packages.newspaper3k
- python313Packages.newspaper3k.dist
- python313Packages.pywebcopy
- python313Packages.pywebcopy.dist
- python313Packages.readability-lxml
- python313Packages.readability-lxml.dist
- python313Packages.recipe-scrapers
- python313Packages.recipe-scrapers.dist
- qutebrowser
- qutebrowser-qt5
- qutebrowser-qt5.dist
- qutebrowser.dist

---

Error logs: `x86_64-linux`

python312Packages.html-sanitizer
<pre>                ),
            ],
            sanitizer=sanitizer,
        )

html_sanitizer/tests.py:424:
_ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _
html_sanitizer/tests.py:15: in run_tests
    self.assertEqual(
E   AssertionError: 'Hell[31 chars]o. This is a tabled line.Hello.This is beginning of the end.\n' != 'Hell[31 chars]o. This is a tabled line.Hello.This is beginning of the end.\r'
E     Hello This is a paragraph.
E   - 	Hello. This is a tabled line.Hello.This is beginning of the end.
E   + 	Hello. This is a tabled line.Hello.This is beginning of the end.

E   ? 	                                                                +
E   -
E    : b"Cleaning 'Hello This is a paragraph. \\n\\tHello. This is a tabled line.Hello.This is beginning of the end.\\r', expected 'Hello This is a paragraph. \\n\\tHello. This is a tabled line.Hello.This is beginning of the end.\\r' but got 'Hello This is a paragraph. \\n\\tHello. This is a tabled line.Hello.This is beginning of the end.\\n'"
=========================== short test summary info ============================
FAILED html_sanitizer/tests.py::SanitizerTestCase::test_keep_typographic_whitespace - AssertionError: 'Hell[31 chars]o. This is a tabled line.Hello.This is begin...
================== 1 failed, 33 passed, 2 deselected in 0.17s ==================</pre>

python312Packages.trafilatura
<pre>  /nix/store/vqrb8bzq74pdg81gm432lgpsw3169d6y-python3.12-urllib3-2.4.0/lib/python3.12/site-packages/urllib3/_request_methods.py:182: DeprecationWarning: URLs without a scheme (ie 'https://') are deprecated and will raise an error in a future version of urllib3. To avoid this DeprecationWarning ensure all URLs start with 'https://' or 'http://'. Read more in this issue: https://github.com/urllib3/urllib3/issues/2920
    return self.urlopen(method, url, **extra_kw)

tests/unit_tests.py::test_deprecations
  /build/trafilatura-2.0.0/trafilatura/core.py:429: PendingDeprecationWarning: "no_fallback" will be deprecated in a future version, use "fast" instead
    warnings.warn(

tests/unit_tests.py::test_deprecations
  /build/trafilatura-2.0.0/trafilatura/core.py:198: PendingDeprecationWarning: "no_fallback" will be deprecated in a future version, use "fast" instead
    warnings.warn(

tests/unit_tests.py::test_deprecations
  /build/trafilatura-2.0.0/trafilatura/core.py:203: PendingDeprecationWarning: "as_dict" will be deprecated, use the .as_dict() method on bare_extraction results
    warnings.warn(

-- Docs: https://docs.pytest.org/en/stable/how-to/capture-warnings.html
=========================== short test summary info ============================
FAILED tests/unit_tests.py::test_external - TypeError: argument of type 'NoneType' is not iterable
FAILED tests/unit_tests.py::test_table_processing - AttributeError: 'NoneType' object has no attribute 'find'
===== 2 failed, 73 passed, 2 skipped, 12 deselected, 4 warnings in 24.28s ======</pre>

python313Packages.html-sanitizer
<pre>                ),
            ],
            sanitizer=sanitizer,
        )

html_sanitizer/tests.py:424:
_ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _
html_sanitizer/tests.py:15: in run_tests
    self.assertEqual(
E   AssertionError: 'Hell[31 chars]o. This is a tabled line.Hello.This is beginning of the end.\n' != 'Hell[31 chars]o. This is a tabled line.Hello.This is beginning of the end.\r'
E     Hello This is a paragraph.
E   - 	Hello. This is a tabled line.Hello.This is beginning of the end.
E   + 	Hello. This is a tabled line.Hello.This is beginning of the end.

E   ? 	                                                                +
E   -
E    : b"Cleaning 'Hello This is a paragraph. \\n\\tHello. This is a tabled line.Hello.This is beginning of the end.\\r', expected 'Hello This is a paragraph. \\n\\tHello. This is a tabled line.Hello.This is beginning of the end.\\r' but got 'Hello This is a paragraph. \\n\\tHello. This is a tabled line.Hello.This is beginning of the end.\\n'"
=========================== short test summary info ============================
FAILED html_sanitizer/tests.py::SanitizerTestCase::test_keep_typographic_whitespace - AssertionError: 'Hell[31 chars]o. This is a tabled line.Hello.This is begin...
================== 1 failed, 33 passed, 2 deselected in 0.19s ==================</pre>

python313Packages.trafilatura
<pre>  /nix/store/g5s2xnjrjfrbnq7avljr8922nacm2pvv-python3.13-urllib3-2.4.0/lib/python3.13/site-packages/urllib3/_request_methods.py:182: DeprecationWarning: URLs without a scheme (ie 'https://') are deprecated and will raise an error in a future version of urllib3. To avoid this DeprecationWarning ensure all URLs start with 'https://' or 'http://'. Read more in this issue: https://github.com/urllib3/urllib3/issues/2920
    return self.urlopen(method, url, **extra_kw)

tests/unit_tests.py::test_deprecations
  /build/trafilatura-2.0.0/trafilatura/core.py:429: PendingDeprecationWarning: "no_fallback" will be deprecated in a future version, use "fast" instead
    warnings.warn(

tests/unit_tests.py::test_deprecations
  /build/trafilatura-2.0.0/trafilatura/core.py:198: PendingDeprecationWarning: "no_fallback" will be deprecated in a future version, use "fast" instead
    warnings.warn(

tests/unit_tests.py::test_deprecations
  /build/trafilatura-2.0.0/trafilatura/core.py:203: PendingDeprecationWarning: "as_dict" will be deprecated, use the .as_dict() method on bare_extraction results
    warnings.warn(

-- Docs: https://docs.pytest.org/en/stable/how-to/capture-warnings.html
=========================== short test summary info ============================
FAILED tests/unit_tests.py::test_external - TypeError: argument of type 'NoneType' is not iterable
FAILED tests/unit_tests.py::test_table_processing - AttributeError: 'NoneType' object has no attribute 'find'
===== 2 failed, 73 passed, 2 skipped, 12 deselected, 4 warnings in 23.53s ======</pre>

tandoor-recipes
<pre>  File "/nix/store/sd81bvmch7njdpwx3lkjslixcbj5mivz-python3-3.13.4/lib/python3.13/importlib/__init__.py", line 88, in import_module
    return _bootstrap._gcd_import(name[level:], package, level)
           ~~~~~~~~~~~~~~~~~~~~~~^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^
  File "<frozen importlib._bootstrap>", line 1387, in _gcd_import
  File "<frozen importlib._bootstrap>", line 1360, in _find_and_load
  File "<frozen importlib._bootstrap>", line 1331, in _find_and_load_unlocked
  File "<frozen importlib._bootstrap>", line 935, in _load_unlocked
  File "<frozen importlib._bootstrap_external>", line 1026, in exec_module
  File "<frozen importlib._bootstrap>", line 488, in _call_with_frames_removed
  File "/build/source/cookbook/urls.py", line 16, in <module>
    from .views import api, data, delete, edit, import_export, lists, new, telegram, views
  File "/build/source/cookbook/views/__init__.py", line 1, in <module>
    import cookbook.views.api
  File "/build/source/cookbook/views/api.py", line 101, in <module>
    from cookbook.views.import_export import get_integration
  File "/build/source/cookbook/views/import_export.py", line 28, in <module>
    from cookbook.integration.recettetek import RecetteTek
  File "/build/source/cookbook/integration/recettetek.py", line 1, in <module>
    import imghdr
ModuleNotFoundError: No module named 'imghdr'</pre>
