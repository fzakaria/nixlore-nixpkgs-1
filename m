From: "doronbehar" <doronbehar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python312Packages.matplotlib: 3.9.0 -> 3.9.1
Date: Mon, 05 Aug 2024 11:31:44 +0000
Message-ID: <332432.c2268853179@nixpkgs.nixlore.dev>
In-Reply-To: <332432@nixpkgs.nixlore.dev>
References: <332432@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/332432#issuecomment-2268853179
X-GitHub-Login: doronbehar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Evaluation seems to be broken on `staging` unrelated to this patch. I built all derivations in `python312Packages.matplotlib.passthru.tests` and I encountered this slightly related issue with `python312Packages.watchfiles`:
```
=================================== FAILURES ===================================
__________________________ test_watch_polling_not_env __________________________

self = <MagicMock name='RustNotify' id='140737314886896'>
args = (['.'], False, False, 300, True, False), kwargs = {}
expected = call(['.'], False, False, 300, True, False)
actual = call(['.'], False, True, 300, True, False)
_error_message = <function NonCallableMock.assert_called_with.<locals>._error_message at 0x7ffff5aa87c0>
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

/nix/store/l014xp1qxdl6gim3zc0jv3mpxhbp346s-python3-3.12.4/lib/python3.12/unittest/mock.py:944: AssertionError

During handling of the above exception, another exception occurred:

self = <MagicMock name='RustNotify' id='140737314886896'>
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

/nix/store/l014xp1qxdl6gim3zc0jv3mpxhbp346s-python3-3.12.4/lib/python3.12/unittest/mock.py:956: AssertionError

During handling of the above exception, another exception occurred:

mocker = <pytest_mock.plugin.MockerFixture object at 0x7ffff5a918b0>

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
=========================== short test summary info ============================
FAILED tests/test_force_polling.py::test_watch_polling_not_env - AssertionError: expected call not found.
============ 1 failed, 149 passed, 3 skipped, 1 deselected in 3.94s ============
/nix/store/1r32fki5z5ivgaikgh8pq0r6vz3b0jpj-stdenv-linux/setup: line 1655: pop_var_context: head of shell_variables not a function context
```
Then, I disabled `test_watch_polling_not_env` test and I encountered this error:
```
=================================== FAILURES ===================================
_________________________________ test_awatch __________________________________

tmp_path = PosixPath('/build/pytest-of-nixbld/pytest-0/test_awatch0')
write_soon = <function write_soon.<locals>.start at 0x7ffff5630540>

    async def test_awatch(tmp_path: Path, write_soon):
        sleep(0.05)
        write_soon(tmp_path / 'foo.txt')
        async for changes in awatch(tmp_path, debounce=50, step=10, watch_filter=None):
>           assert changes == {(Change.added, str(tmp_path / 'foo.txt'))}
E           AssertionError: assert {(<Change.add...est_awatch0')} == {(<Change.add...ch0/foo.txt')}
E             
E             Extra items in the left set:
E             (<Change.modified: 2>, '/build/pytest-of-nixbld/pytest-0/test_awatch0')
E             Use -v to get more diff

tests/test_watch.py:42: AssertionError
------------------------------ Captured log call -------------------------------
watchfiles.main INFO: 2 changes detected
=========================== short test summary info ============================
FAILED tests/test_watch.py::test_awatch - AssertionError: assert {(<Change.add...est_awatch0')} == {(<Change.add...ch...
============ 1 failed, 148 passed, 3 skipped, 2 deselected in 3.81s ============
/nix/store/1r32fki5z5ivgaikgh8pq0r6vz3b0jpj-stdenv-linux/setup: line 1655: pop_var_context: head of shell_variables not a function context
```
So I disabled `test_awatch` too. All this was done in [my `pkg/matplotlib@master` branch](https://github.com/NixOS/nixpkgs/compare/master...doronbehar:nixpkgs:pkg/matplotlib%40master?expand=1). CCing @fabaff as the maintainer of `python312Packages.watchfiles`.
