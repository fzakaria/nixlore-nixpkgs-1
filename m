From: "Hythera" <Hythera@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] netket: init at 3.21.0
Date: Sat, 04 Apr 2026 12:32:38 +0000
Message-ID: <296740.c4187051489@nixpkgs.nixlore.dev>
In-Reply-To: <296740@nixpkgs.nixlore.dev>
References: <296740@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/296740#issuecomment-4187051489
X-GitHub-Login: Hythera
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Tests currently fail for me.

## `nixpkgs-review` result

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha)

Command: `nixpkgs-review pr 296740`
Commit: [`33279e763b78f5ef1fbf2a38757d8f17874a6700`](https://github.com/NixOS/nixpkgs/commit/33279e763b78f5ef1fbf2a38757d8f17874a6700) ([subsequent changes](https://github.com/NixOS/nixpkgs/compare/33279e763b78f5ef1fbf2a38757d8f17874a6700..pull/296740/head))
Merge: [`079d8cdb524c794ff803a23f7080fab23b9933d8`](https://github.com/NixOS/nixpkgs/commit/079d8cdb524c794ff803a23f7080fab23b9933d8)

Logs: https://github.com/Hythera/nixpkgs-review-gha/actions/runs/23977766128

---
### `x86_64-linux`

  :x: 6 packages failed to build:

- python313Packages.netket
- python313Packages.netket.dist
- python313Packages.plum-dispatch
- python313Packages.plum-dispatch.dist
- python314Packages.plum-dispatch
- python314Packages.plum-dispatch.dist

---

Error logs: `x86_64-linux`

python313Packages.plum-dispatch
<pre>tests/test_cache.py:26: AssertionError
=============================== warnings summary ===============================
tests/test_type.py::test_is_faithful
  /nix/store/48jaiysrjzh63b34y77hak61akjkcyim-python3.13-plum-dispatch-2.8.0/lib/python3.13/site-packages/plum/_type.py:298: UserWarning: Could not resolve the type hint of `1`. I have ended the resolution here to not make your code break, but some types might not be working correctly. Please open an issue at https://github.com/beartype/plum.
    return _is_faithful(resolve_type_hint(x))

-- Docs: https://docs.pytest.org/en/stable/how-to/capture-warnings.html
=========================== short test summary info ============================
SKIPPED [2] ../../nix/store/0wnscii4625qqnngfh93mw44lxq5w5b2-python3.13-pytest-9.0.2/lib/python3.13/site-packages/_pytest/unittest.py:498: `multipledispatch` is not installed.
SKIPPED [8] ../../nix/store/0wnscii4625qqnngfh93mw44lxq5w5b2-python3.13-pytest-9.0.2/lib/python3.13/site-packages/_pytest/unittest.py:498: `multipledispatch` and `multimethod` not installed.
SKIPPED [3] ../../nix/store/0wnscii4625qqnngfh93mw44lxq5w5b2-python3.13-pytest-9.0.2/lib/python3.13/site-packages/_pytest/unittest.py:498: `package` is not a real package.
SKIPPED [15] ../../nix/store/0wnscii4625qqnngfh93mw44lxq5w5b2-python3.13-pytest-9.0.2/lib/python3.13/site-packages/_pytest/unittest.py:498: Example code
SKIPPED [1] ../../nix/store/0wnscii4625qqnngfh93mw44lxq5w5b2-python3.13-pytest-9.0.2/lib/python3.13/site-packages/_pytest/unittest.py:498: Definition
SKIPPED [11] ../../nix/store/0wnscii4625qqnngfh93mw44lxq5w5b2-python3.13-pytest-9.0.2/lib/python3.13/site-packages/_pytest/unittest.py:498: Requires `tensorflow`.
SKIPPED [1] ../../nix/store/0wnscii4625qqnngfh93mw44lxq5w5b2-python3.13-pytest-9.0.2/lib/python3.13/site-packages/_pytest/unittest.py:498: Example
SKIPPED [2] ../../nix/store/0wnscii4625qqnngfh93mw44lxq5w5b2-python3.13-pytest-9.0.2/lib/python3.13/site-packages/_pytest/unittest.py:498: Result depends on NumPy version.
XFAIL tests/test_init.py::test_beartype_on_strategy
XFAIL tests/test_signature.py::test_117_case2 - bug #117
FAILED tests/test_cache.py::test_cache_class - assert 8.069992065429688 &lt;= (50 * 0.1506805419921875)
======= 1 failed, 393 passed, 43 skipped, 2 xfailed, 1 warning in 12.60s =======</pre>

python314Packages.plum-dispatch
<pre>SKIPPED [1] ../../nix/store/jr72lvbd30knbc3y1c17pd1rnxpll5f9-python3.14-pytest-9.0.2/lib/python3.14/site-packages/_pytest/unittest.py:498: Example
SKIPPED [2] ../../nix/store/jr72lvbd30knbc3y1c17pd1rnxpll5f9-python3.14-pytest-9.0.2/lib/python3.14/site-packages/_pytest/unittest.py:498: Result depends on NumPy version.
XFAIL tests/test_init.py::test_beartype_on_strategy
XFAIL tests/test_signature.py::test_117_case2 - bug #117
ERROR tests/test_alias.py::test_union_alias[str] - TypeError: cannot set &#x27;__repr__&#x27; attribute of immutable type &#x27;typing.Union&#x27;
ERROR tests/test_alias.py::test_union_alias[repr] - TypeError: cannot set &#x27;__repr__&#x27; attribute of immutable type &#x27;typing.Union&#x27;
ERROR tests/test_alias.py::test_uniontype_alias[str] - TypeError: cannot set &#x27;__repr__&#x27; attribute of immutable type &#x27;typing.Union&#x27;
ERROR tests/test_alias.py::test_uniontype_alias[repr] - TypeError: cannot set &#x27;__repr__&#x27; attribute of immutable type &#x27;typing.Union&#x27;
ERROR tests/test_alias.py::test_optional - TypeError: cannot set &#x27;__repr__&#x27; attribute of immutable type &#x27;typing.Union&#x27;
ERROR tests/test_alias.py::test_double_registration - TypeError: cannot set &#x27;__repr__&#x27; attribute of immutable type &#x27;typing.Union&#x27;
FAILED tests/test_util.py::test_repr_short - AssertionError: assert &#x27;int | float&#x27; == &#x27;typing.Union[int, float]&#x27;
FAILED docs/comparison.md::line:89,column:1
FAILED docs/union_aliases.md::line:47,column:1
FAILED docs/union_aliases.md::line:49,column:1
FAILED docs/union_aliases.md::line:72,column:1
FAILED docs/union_aliases.md::line:75,column:1
FAILED docs/union_aliases.md::line:78,column:1
FAILED docs/union_aliases.md::line:81,column:1
FAILED docs/union_aliases.md::line:103,column:1
== 9 failed, 379 passed, 43 skipped, 2 xfailed, 1 warning, 6 errors in 20.59s ==</pre>

---
### `aarch64-linux`

  :x: 2 packages failed to build:

- python314Packages.plum-dispatch
- python314Packages.plum-dispatch.dist

  :white_check_mark: 4 packages built:

- python313Packages.netket
- python313Packages.netket.dist
- python313Packages.plum-dispatch
- python313Packages.plum-dispatch.dist

---

Error logs: `aarch64-linux`

python314Packages.plum-dispatch
<pre>SKIPPED [1] ../../nix/store/0mg9jw8ysmmn6iz5ib4ypfw9q6d4cn09-python3.14-pytest-9.0.2/lib/python3.14/site-packages/_pytest/unittest.py:498: Example
SKIPPED [2] ../../nix/store/0mg9jw8ysmmn6iz5ib4ypfw9q6d4cn09-python3.14-pytest-9.0.2/lib/python3.14/site-packages/_pytest/unittest.py:498: Result depends on NumPy version.
XFAIL tests/test_init.py::test_beartype_on_strategy
XFAIL tests/test_signature.py::test_117_case2 - bug #117
ERROR tests/test_alias.py::test_union_alias[str] - TypeError: cannot set &#x27;__repr__&#x27; attribute of immutable type &#x27;typing.Union&#x27;
ERROR tests/test_alias.py::test_union_alias[repr] - TypeError: cannot set &#x27;__repr__&#x27; attribute of immutable type &#x27;typing.Union&#x27;
ERROR tests/test_alias.py::test_uniontype_alias[str] - TypeError: cannot set &#x27;__repr__&#x27; attribute of immutable type &#x27;typing.Union&#x27;
ERROR tests/test_alias.py::test_uniontype_alias[repr] - TypeError: cannot set &#x27;__repr__&#x27; attribute of immutable type &#x27;typing.Union&#x27;
ERROR tests/test_alias.py::test_optional - TypeError: cannot set &#x27;__repr__&#x27; attribute of immutable type &#x27;typing.Union&#x27;
ERROR tests/test_alias.py::test_double_registration - TypeError: cannot set &#x27;__repr__&#x27; attribute of immutable type &#x27;typing.Union&#x27;
FAILED tests/test_util.py::test_repr_short - AssertionError: assert &#x27;int | float&#x27; == &#x27;typing.Union[int, float]&#x27;
FAILED docs/comparison.md::line:89,column:1
FAILED docs/union_aliases.md::line:47,column:1
FAILED docs/union_aliases.md::line:49,column:1
FAILED docs/union_aliases.md::line:72,column:1
FAILED docs/union_aliases.md::line:75,column:1
FAILED docs/union_aliases.md::line:78,column:1
FAILED docs/union_aliases.md::line:81,column:1
FAILED docs/union_aliases.md::line:103,column:1
== 9 failed, 379 passed, 43 skipped, 2 xfailed, 1 warning, 6 errors in 9.57s ===</pre>

---
### `x86_64-darwin` (sandbox = relaxed)

  :x: 4 packages failed to build:

- python313Packages.plum-dispatch
- python313Packages.plum-dispatch.dist
- python314Packages.plum-dispatch
- python314Packages.plum-dispatch.dist

---

Error logs: `x86_64-darwin`

python313Packages.plum-dispatch
<pre>tests/test_method.py:175: AssertionError
=============================== warnings summary ===============================
tests/test_type.py::test_is_faithful
  /nix/store/wzpqlnzqknbkrllyibppaf7sm83r7kvf-python3.13-plum-dispatch-2.8.0/lib/python3.13/site-packages/plum/_type.py:298: UserWarning: Could not resolve the type hint of `1`. I have ended the resolution here to not make your code break, but some types might not be working correctly. Please open an issue at https://github.com/beartype/plum.
    return _is_faithful(resolve_type_hint(x))

-- Docs: https://docs.pytest.org/en/stable/how-to/capture-warnings.html
=========================== short test summary info ============================
SKIPPED [2] ../../../store/zgssf2rq8g0dbqj1lfyfs87l6ipfjyl4-python3.13-pytest-9.0.2/lib/python3.13/site-packages/_pytest/unittest.py:498: `multipledispatch` is not installed.
SKIPPED [8] ../../../store/zgssf2rq8g0dbqj1lfyfs87l6ipfjyl4-python3.13-pytest-9.0.2/lib/python3.13/site-packages/_pytest/unittest.py:498: `multipledispatch` and `multimethod` not installed.
SKIPPED [3] ../../../store/zgssf2rq8g0dbqj1lfyfs87l6ipfjyl4-python3.13-pytest-9.0.2/lib/python3.13/site-packages/_pytest/unittest.py:498: `package` is not a real package.
SKIPPED [15] ../../../store/zgssf2rq8g0dbqj1lfyfs87l6ipfjyl4-python3.13-pytest-9.0.2/lib/python3.13/site-packages/_pytest/unittest.py:498: Example code
SKIPPED [1] ../../../store/zgssf2rq8g0dbqj1lfyfs87l6ipfjyl4-python3.13-pytest-9.0.2/lib/python3.13/site-packages/_pytest/unittest.py:498: Definition
SKIPPED [11] ../../../store/zgssf2rq8g0dbqj1lfyfs87l6ipfjyl4-python3.13-pytest-9.0.2/lib/python3.13/site-packages/_pytest/unittest.py:498: Requires `tensorflow`.
SKIPPED [1] ../../../store/zgssf2rq8g0dbqj1lfyfs87l6ipfjyl4-python3.13-pytest-9.0.2/lib/python3.13/site-packages/_pytest/unittest.py:498: Example
SKIPPED [2] ../../../store/zgssf2rq8g0dbqj1lfyfs87l6ipfjyl4-python3.13-pytest-9.0.2/lib/python3.13/site-packages/_pytest/unittest.py:498: Result depends on NumPy version.
XFAIL tests/test_init.py::test_beartype_on_strategy
XFAIL tests/test_signature.py::test_117_case2 - bug #117
FAILED tests/test_method.py::test_methodlist_repr - AssertionError: assert &#x27;List of 2 me...] f(x: float)&#x27; == &#x27;List of 2 me...x1...
======= 1 failed, 393 passed, 43 skipped, 2 xfailed, 1 warning in 17.22s =======</pre>

python314Packages.plum-dispatch
<pre>SKIPPED [2] ../../../store/vf6vq8k9k4bd5chycmd0y0gnxy0sf48j-python3.14-pytest-9.0.2/lib/python3.14/site-packages/_pytest/unittest.py:498: Result depends on NumPy version.
XFAIL tests/test_init.py::test_beartype_on_strategy
XFAIL tests/test_signature.py::test_117_case2 - bug #117
ERROR tests/test_alias.py::test_union_alias[str] - TypeError: cannot set &#x27;__repr__&#x27; attribute of immutable type &#x27;typing.Union&#x27;
ERROR tests/test_alias.py::test_union_alias[repr] - TypeError: cannot set &#x27;__repr__&#x27; attribute of immutable type &#x27;typing.Union&#x27;
ERROR tests/test_alias.py::test_uniontype_alias[str] - TypeError: cannot set &#x27;__repr__&#x27; attribute of immutable type &#x27;typing.Union&#x27;
ERROR tests/test_alias.py::test_uniontype_alias[repr] - TypeError: cannot set &#x27;__repr__&#x27; attribute of immutable type &#x27;typing.Union&#x27;
ERROR tests/test_alias.py::test_optional - TypeError: cannot set &#x27;__repr__&#x27; attribute of immutable type &#x27;typing.Union&#x27;
ERROR tests/test_alias.py::test_double_registration - TypeError: cannot set &#x27;__repr__&#x27; attribute of immutable type &#x27;typing.Union&#x27;
FAILED tests/test_method.py::test_methodlist_repr - AssertionError: assert &#x27;List of 2 me...] f(x: float)&#x27; == &#x27;List of 2 me...x1...
FAILED tests/test_util.py::test_repr_short - AssertionError: assert &#x27;int | float&#x27; == &#x27;typing.Union[int, float]&#x27;
FAILED docs/comparison.md::line:89,column:1
FAILED docs/union_aliases.md::line:47,column:1
FAILED docs/union_aliases.md::line:49,column:1
FAILED docs/union_aliases.md::line:72,column:1
FAILED docs/union_aliases.md::line:75,column:1
FAILED docs/union_aliases.md::line:78,column:1
FAILED docs/union_aliases.md::line:81,column:1
FAILED docs/union_aliases.md::line:103,column:1
= 10 failed, 378 passed, 43 skipped, 2 xfailed, 1 warning, 6 errors in 17.62s ==</pre>

---
### `aarch64-darwin` (sandbox = relaxed)

  :x: 4 packages failed to build:

- python313Packages.plum-dispatch
- python313Packages.plum-dispatch.dist
- python314Packages.plum-dispatch
- python314Packages.plum-dispatch.dist

---

Error logs: `aarch64-darwin`

python313Packages.plum-dispatch
<pre>tests/test_method.py:175: AssertionError
=============================== warnings summary ===============================
tests/test_type.py::test_is_faithful
  /nix/store/762k5c459rimhf5arnp6zg3gb1wm9vcz-python3.13-plum-dispatch-2.8.0/lib/python3.13/site-packages/plum/_type.py:298: UserWarning: Could not resolve the type hint of `1`. I have ended the resolution here to not make your code break, but some types might not be working correctly. Please open an issue at https://github.com/beartype/plum.
    return _is_faithful(resolve_type_hint(x))

-- Docs: https://docs.pytest.org/en/stable/how-to/capture-warnings.html
=========================== short test summary info ============================
SKIPPED [2] ../../../store/0xm2ndxjgabk4h0j78xix5grswigdk0q-python3.13-pytest-9.0.2/lib/python3.13/site-packages/_pytest/unittest.py:498: `multipledispatch` is not installed.
SKIPPED [8] ../../../store/0xm2ndxjgabk4h0j78xix5grswigdk0q-python3.13-pytest-9.0.2/lib/python3.13/site-packages/_pytest/unittest.py:498: `multipledispatch` and `multimethod` not installed.
SKIPPED [3] ../../../store/0xm2ndxjgabk4h0j78xix5grswigdk0q-python3.13-pytest-9.0.2/lib/python3.13/site-packages/_pytest/unittest.py:498: `package` is not a real package.
SKIPPED [15] ../../../store/0xm2ndxjgabk4h0j78xix5grswigdk0q-python3.13-pytest-9.0.2/lib/python3.13/site-packages/_pytest/unittest.py:498: Example code
SKIPPED [1] ../../../store/0xm2ndxjgabk4h0j78xix5grswigdk0q-python3.13-pytest-9.0.2/lib/python3.13/site-packages/_pytest/unittest.py:498: Definition
SKIPPED [11] ../../../store/0xm2ndxjgabk4h0j78xix5grswigdk0q-python3.13-pytest-9.0.2/lib/python3.13/site-packages/_pytest/unittest.py:498: Requires `tensorflow`.
SKIPPED [1] ../../../store/0xm2ndxjgabk4h0j78xix5grswigdk0q-python3.13-pytest-9.0.2/lib/python3.13/site-packages/_pytest/unittest.py:498: Example
SKIPPED [2] ../../../store/0xm2ndxjgabk4h0j78xix5grswigdk0q-python3.13-pytest-9.0.2/lib/python3.13/site-packages/_pytest/unittest.py:498: Result depends on NumPy version.
XFAIL tests/test_init.py::test_beartype_on_strategy
XFAIL tests/test_signature.py::test_117_case2 - bug #117
FAILED tests/test_method.py::test_methodlist_repr - AssertionError: assert &#x27;List of 2 me...] f(x: float)&#x27; == &#x27;List of 2 me...x1...
======= 1 failed, 393 passed, 43 skipped, 2 xfailed, 1 warning in 8.34s ========</pre>

python314Packages.plum-dispatch
<pre>SKIPPED [2] ../../../store/6h20p70sarz54hg3k9711sb96a7ghvnj-python3.14-pytest-9.0.2/lib/python3.14/site-packages/_pytest/unittest.py:498: Result depends on NumPy version.
XFAIL tests/test_init.py::test_beartype_on_strategy
XFAIL tests/test_signature.py::test_117_case2 - bug #117
ERROR tests/test_alias.py::test_union_alias[str] - TypeError: cannot set &#x27;__repr__&#x27; attribute of immutable type &#x27;typing.Union&#x27;
ERROR tests/test_alias.py::test_union_alias[repr] - TypeError: cannot set &#x27;__repr__&#x27; attribute of immutable type &#x27;typing.Union&#x27;
ERROR tests/test_alias.py::test_uniontype_alias[str] - TypeError: cannot set &#x27;__repr__&#x27; attribute of immutable type &#x27;typing.Union&#x27;
ERROR tests/test_alias.py::test_uniontype_alias[repr] - TypeError: cannot set &#x27;__repr__&#x27; attribute of immutable type &#x27;typing.Union&#x27;
ERROR tests/test_alias.py::test_optional - TypeError: cannot set &#x27;__repr__&#x27; attribute of immutable type &#x27;typing.Union&#x27;
ERROR tests/test_alias.py::test_double_registration - TypeError: cannot set &#x27;__repr__&#x27; attribute of immutable type &#x27;typing.Union&#x27;
FAILED tests/test_method.py::test_methodlist_repr - AssertionError: assert &#x27;List of 2 me...] f(x: float)&#x27; == &#x27;List of 2 me...x1...
FAILED tests/test_util.py::test_repr_short - AssertionError: assert &#x27;int | float&#x27; == &#x27;typing.Union[int, float]&#x27;
FAILED docs/comparison.md::line:89,column:1
FAILED docs/union_aliases.md::line:47,column:1
FAILED docs/union_aliases.md::line:49,column:1
FAILED docs/union_aliases.md::line:72,column:1
FAILED docs/union_aliases.md::line:75,column:1
FAILED docs/union_aliases.md::line:78,column:1
FAILED docs/union_aliases.md::line:81,column:1
FAILED docs/union_aliases.md::line:103,column:1
== 10 failed, 378 passed, 43 skipped, 2 xfailed, 1 warning, 6 errors in 8.53s ==</pre>
