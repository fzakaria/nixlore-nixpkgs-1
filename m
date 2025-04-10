From: "Pleune" <Pleune@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Build failure: python3Packages.watchfiles
Date: Thu, 10 Apr 2025 13:48:45 +0000
Message-ID: <397678@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/397678
X-GitHub-Login: Pleune
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Nixpkgs version

- Unstable (25.05)

### Steps to reproduce

Simply build python3Packages.watchfiles

### Can Hydra reproduce this build failure?

No, Hydra cannot reproduce this build failure.

### Link to Hydra build job

_No response_

### Relevant log output
```console
============================= test session starts ==============================
platform linux -- Python 3.12.9, pytest-8.3.5, pluggy-1.5.0
rootdir: /build/source
configfile: pyproject.toml
testpaths: tests
plugins: mock-3.14.0, timeout-2.3.1, anyio-4.8.0
timeout: 10.0s
timeout method: signal
timeout func_only: False
collecting ... ^Mcollected 155 items / 1 deselected / 154 selected

tests/test_cli.py .......................                                [ 14%]
tests/test_docs.py .........s                                            [ 21%]
tests/test_filters.py ..................                                 [ 33%]
tests/test_force_polling.py F..........................                  [ 50%]
tests/test_run_process.py ..s.....................                       [ 66%]
tests/test_rust_notify.py ....................................           [ 89%]
tests/test_watch.py ...F...........s                                     [100%]

=================================== FAILURES ===================================
__________________________ test_watch_polling_not_env __________________________

self = <MagicMock name='RustNotify' id='140737311295728'>
args = (['.'], False, False, 300, True, False), kwargs = {}
expected = call(['.'], False, False, 300, True, False)
actual = call(['.'], False, True, 300, True, False)
_error_message = <function NonCallableMock.assert_called_with.<locals>._error_message at 0x7ffff57de700>
cause = None

    def assert_called_with(self, /, *args, **kwargs):
        """assert that the last call was made with the specified arguments.

        Raises an AssertionError if the args and keyword args passed in are
        different to the last call to the mock."""
        if self.call_args is None:
            expected = self._format_mock_call_signature(args, kwargs)
            actual = 'not called.'
            error_message = ('expected call not found.\nExpected: %s\n  Actual: %s'
                    % (expected, actual))
            raise AssertionError(error_message)

        def _error_message():
            msg = self._format_mock_failure_message(args, kwargs)
            return msg
        expected = self._call_matcher(_Call((args, kwargs), two=True))
        actual = self._call_matcher(self.call_args)
        if actual != expected:
            cause = expected if isinstance(expected, Exception) else None
>           raise AssertionError(_error_message()) from cause
E           AssertionError: expected call not found.
E           Expected: RustNotify(['.'], False, False, 300, True, False)
E             Actual: RustNotify(['.'], False, True, 300, True, False)

/nix/store/f2krmq3iv5nibcvn4rw7nrnrciqprdkh-python3-3.12.9/lib/python3.12/unittest/mock.py:949: AssertionError

During handling of the above exception, another exception occurred:

self = <MagicMock name='RustNotify' id='140737311295728'>
args = (['.'], False, False, 300, True, False), kwargs = {}

    def assert_called_once_with(self, /, *args, **kwargs):
        """assert that the mock was called exactly once and that that call was
        with the specified arguments."""
        if not self.call_count == 1:
            msg = ("Expected '%s' to be called once. Called %s times.%s"
                   % (self._mock_name or 'mock',
                      self.call_count,
                      self._calls_repr()))
            raise AssertionError(msg)
>       return self.assert_called_with(*args, **kwargs)
E       AssertionError: expected call not found.
E       Expected: RustNotify(['.'], False, False, 300, True, False)
E         Actual: RustNotify(['.'], False, True, 300, True, False)
E
E       pytest introspection follows:
E
E       Args:
E       assert (['.'], False..., True, False) == (['.'], False..., True, False)
E
E         At index 2 diff: True != False
E         Use -v to get more diff

/nix/store/f2krmq3iv5nibcvn4rw7nrnrciqprdkh-python3-3.12.9/lib/python3.12/unittest/mock.py:961: AssertionError

During handling of the above exception, another exception occurred:

mocker = <pytest_mock.plugin.MockerFixture object at 0x7ffff5727bf0>

    def test_watch_polling_not_env(mocker):
        m = mocker.patch('watchfiles.main.RustNotify', return_value=MockRustNotify())

        for _ in watch('.'):
            pass

>       m.assert_called_once_with(['.'], False, False, 300, True, False)
E       AssertionError: expected call not found.
E       Expected: RustNotify(['.'], False, False, 300, True, False)
E         Actual: RustNotify(['.'], False, True, 300, True, False)
E
E       pytest introspection follows:
E
E       Args:
E       assert (['.'], False..., True, False) == (['.'], False..., True, False)
E
E         At index 2 diff: True != False
E         Use -v to get more diff

tests/test_force_polling.py:32: AssertionError
____________________________ test_await_stop_event _____________________________

tmp_path = PosixPath('/build/pytest-of-nixbld/pytest-0/test_await_stop_event0')
write_soon = <function write_soon.<locals>.start at 0x7ffff52fe340>

    @pytest.mark.filterwarnings('ignore::DeprecationWarning')
    async def test_await_stop_event(tmp_path: Path, write_soon):
        sleep(0.05)
        write_soon(tmp_path / 'foo.txt')
        stop_event = anyio.Event()
        async for changes in awatch(tmp_path, debounce=50, step=10, watch_filter=None, stop_event=stop_event):
>           assert changes == {(Change.added, str(tmp_path / 'foo.txt'))}
E           AssertionError: assert {(<Change.add...stop_event0')} == {(<Change.add...nt0/foo.txt')}
E
E             Extra items in the left set:
E             (<Change.modified: 2>, '/build/pytest-of-nixbld/pytest-0/test_await_stop_event0')
E             Use -v to get more diff

tests/test_watch.py:58: AssertionError
------------------------------ Captured log call -------------------------------
watchfiles.main INFO: 2 changes detected
=========================== short test summary info ============================
FAILED tests/test_force_polling.py::test_watch_polling_not_env - AssertionError: expected call not found.
FAILED tests/test_watch.py::test_await_stop_event - AssertionError: assert {(<Change.add...stop_event0')} == {(<Change.add...nt...
============ 2 failed, 149 passed, 3 skipped, 1 deselected in 3.81s ============
lines 204-254/254 (END)
```
### Additional context

Still doing some investigating here, but I am running this build on nix on WSL2, so perhaps that is relevant.

### System metadata

 - system: `"x86_64-linux"`
 - host os: `Linux 5.15.167.4-microsoft-standard-WSL2, NixOS, 25.05 (Warbler), 25.05.20250129.9d3ae80`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.25.5`
 - channels(root): `""`
 - nixpkgs: `/etc/nix/inputs/nixpkgs`

### Notify maintainers

@fabaff
---

**Note for maintainers:** Please tag this issue in your pull request description. (i.e. `Resolves #ISSUE`.)

### I assert that this issue is relevant for Nixpkgs

- [x] I assert that this is a bug and not a support request.
- [x] I assert that this is not a [duplicate of an existing issue](https://github.com/NixOS/nixpkgs/issues?q=is%3Aopen+is%3Aissue+label%3A%220.kind%3A+build+failure%22).
- [x] I assert that I have read the [NixOS Code of Conduct](https://github.com/NixOS/.github/blob/master/CODE_OF_CONDUCT.md) and agree to abide by it.

### Is this issue important to you?

Add a :+1: [reaction] to [issues you find important].

[reaction]: https://github.blog/2016-03-10-add-reactions-to-pull-requests-issues-and-comments/
[issues you find important]: https://github.com/NixOS/nixpkgs/issues?q=is%3Aissue+is%3Aopen+sort%3Areactions-%2B1-desc

---
GitHub: https://github.com/NixOS/nixpkgs/issues/397678
