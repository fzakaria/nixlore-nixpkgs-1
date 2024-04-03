From: "ghost" <ghost@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Build failure: nix-format-unstable build can fail on GH checks
Date: Wed, 03 Apr 2024 15:27:38 +0000
Message-ID: <301268@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/301268
X-GitHub-Login: ghost
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Steps To Reproduce

commit d94495d5bccd3d7ae510ea51ff178d929921e731 added `check-nix-format.yml`

https://github.com/NixOS/nixpkgs/actions/runs/8540287690/job/23396972473

the new check-format GH job needs to rebuild lots of stuff when run on staging and its dependencies seem to be flaky, causing the test to fail.

### Build log

https://github.com/NixOS/nixpkgs/actions/runs/8540287690/job/23396972473
```console
=================================== FAILURES ===================================
_________________ test_too_many_requests_retry_after_int_delay _________________
[gw1] linux -- Python 3.11.8 /nix/store/gd3shnza1i50zn8zs04fa729ribr88m9-python3-3.11.8/bin/python3.11

app = <SphinxTestApp buildername='linkcheck'>
capsys = <_pytest.capture.CaptureFixture object at 0x7fffef16de90>
status = <_io.StringIO object at 0x7fffedb06c20>

    @pytest.mark.sphinx('linkcheck', testroot='linkcheck-localserver', freshenv=True)
    def test_too_many_requests_retry_after_int_delay(app, capsys, status):
        with http_server(make_retry_after_handler([(429, "0"), (200, None)])), \
             mock.patch("sphinx.builders.linkcheck.DEFAULT_DELAY", 0), \
             mock.patch("sphinx.builders.linkcheck.QUEUE_POLL_SECS", 0.01):
            app.build()
        content = (app.outdir / 'output.json').read_text(encoding='utf8')
>       assert json.loads(content) == {
            "filename": "index.rst",
            "lineno": 1,
            "status": "working",
            "code": 0,
            "uri": "http://localhost:7777/",
            "info": "",
        }
E       AssertionError

tests/test_build_linkcheck.py:758: AssertionError
--------------------------- Captured stdout teardown ---------------------------
# testroot: root
# builder: linkcheck
# srcdir: /build/pytest-of-nixbld/pytest-0/popen-gw1/linkcheck-localserver
# outdir: /build/pytest-of-nixbld/pytest-0/popen-gw1/linkcheck-localserver/_build/linkcheck
# status: 
Running Sphinx v7.2.6
building [mo]: targets for 0 po files that are out of date
writing output... 
building [linkcheck]: targets for 1 source files that are out of date
updating environment: [new config] 1 added, 0 changed, 0 removed
reading sources... [100%] index
looking for now-outdated files... none found
pickling environment... done
checking consistency... done
preparing documents... done
copying assets... done
writing output... [100%] index

(           index: line    1) broken    http://localhost:7777/ - HTTPConnectionPool(host='localhost', port=7777): Read timed out. (read timeout=0.05)
build finished with problems.

# warning: 

=============================== warnings summary ===============================
tests/test_build_html.py::test_validate_html_extra_path
  /build/source/sphinx/builders/html/__init__.py:1262: RemovedInSphinx80Warning: Sphinx 8 will drop support for representing paths as strings. Use "pathlib.Path" or "os.fspath" instead.
    config.html_extra_path.remove(entry)

tests/test_build_html.py::test_validate_html_extra_path
  /build/source/sphinx/builders/html/__init__.py:1258: RemovedInSphinx80Warning: Sphinx 8 will drop support for representing paths as strings. Use "pathlib.Path" or "os.fspath" instead.
    config.html_extra_path.remove(entry)

tests/test_build_html.py::test_validate_html_static_path
  /build/source/sphinx/builders/html/__init__.py:1275: RemovedInSphinx80Warning: Sphinx 8 will drop support for representing paths as strings. Use "pathlib.Path" or "os.fspath" instead.
    config.html_static_path.remove(entry)

tests/test_build_html.py::test_validate_html_static_path
  /build/source/sphinx/builders/html/__init__.py:1271: RemovedInSphinx80Warning: Sphinx 8 will drop support for representing paths as strings. Use "pathlib.Path" or "os.fspath" instead.
    config.html_static_path.remove(entry)

-- Docs: https://docs.pytest.org/en/stable/how-to/capture-warnings.html
=========================== short test summary info ============================
FAILED tests/test_build_linkcheck.py::test_too_many_requests_retry_after_int_delay - AssertionError
=========== 1 failed, 2017 passed, 31 skipped, 4 warnings in 46.84s ============
/nix/store/v5lsd029lz5lfhamivbgqyp3zdv94ah2-stdenv-linux/setup: line 1578: pop_var_context: head of shell_variables not a function context
error: builder for '/nix/store/j9xwyflla0nvw81kdikkmyp3xnfvq6g2-python3.11-sphinx-7.2.6.drv' failed with exit code 1;
       last 25 log lines:
       >
       > # warning:
       >
       > =============================== warnings summary ===============================
       > tests/test_build_html.py::test_validate_html_extra_path
       >   /build/source/sphinx/builders/html/__init__.py:1262: RemovedInSphinx80Warning: Sphinx 8 will drop support for representing paths as strings. Use "pathlib.Path" or "os.fspath" instead.
       >     config.html_extra_path.remove(entry)
       >
       > tests/test_build_html.py::test_validate_html_extra_path
       >   /build/source/sphinx/builders/html/__init__.py:1258: RemovedInSphinx80Warning: Sphinx 8 will drop support for representing paths as strings. Use "pathlib.Path" or "os.fspath" instead.
       >     config.html_extra_path.remove(entry)
       >
       > tests/test_build_html.py::test_validate_html_static_path
       >   /build/source/sphinx/builders/html/__init__.py:1275: RemovedInSphinx80Warning: Sphinx 8 will drop support for representing paths as strings. Use "pathlib.Path" or "os.fspath" instead.
       >     config.html_static_path.remove(entry)
       >
       > tests/test_build_html.py::test_validate_html_static_path
       >   /build/source/sphinx/builders/html/__init__.py:1271: RemovedInSphinx80Warning: Sphinx 8 will drop support for representing paths as strings. Use "pathlib.Path" or "os.fspath" instead.
       >     config.html_static_path.remove(entry)
       >
       > -- Docs: https://docs.pytest.org/en/stable/how-to/capture-warnings.html
       > =========================== short test summary info ============================
       > FAILED tests/test_build_linkcheck.py::test_too_many_requests_retry_after_int_delay - AssertionError
       > =========== 1 failed, 2017 passed, 31 skipped, 4 warnings in 46.84s ============
       > /nix/store/v5lsd029lz5lfhamivbgqyp3zdv94ah2-stdenv-linux/setup: line 1578: pop_var_context: head of shell_variables not a function context
       For full logs, run 'nix log /nix/store/j9xwyflla0nvw81kdikkmyp3xnfvq6g2-python3.11-sphinx-7.2.6.drv'.
error: 1 dependencies of derivation '/nix/store/z5khlkqncy92756kdk51djagk3szk2fb-ghc-9.6.4.drv' failed to build
error: 1 dependencies of derivation '/nix/store/6gj21qm1596akb9hbpy0dpgqq7nl4rl4-nixfmt-unstable-2024-03-01.drv' failed to build
Error: Process completed with exit code 1.
```
```
log here if short otherwise a link to a gist
```
### Additional context

Add any other context about the problem here.

### Notify maintainers

### Metadata

Please run `nix-shell -p nix-info --run "nix-info -m"` and paste the result.
```console
[user@system:~]$ nix-shell -p nix-info --run "nix-info -m"
output here
```
@ConnorBaker

---

Add a :+1: [reaction] to [issues you find important].

[reaction]: https://github.blog/2016-03-10-add-reactions-to-pull-requests-issues-and-comments/
[issues you find important]: https://github.com/NixOS/nixpkgs/issues?q=is%3Aissue+is%3Aopen+sort%3Areactions-%2B1-desc

---
GitHub: https://github.com/NixOS/nixpkgs/issues/301268
