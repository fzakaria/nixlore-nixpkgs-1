From: "natsukium" <natsukium@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python3Packages.pymongo-inmemory: 0.3.1 -> 0.4.0
Date: Sun, 29 Oct 2023 06:58:36 +0000
Message-ID: <263981.c1784016513@nixpkgs.nixlore.dev>
In-Reply-To: <263981@nixpkgs.nixlore.dev>
References: <263981@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/263981#issuecomment-1784016513
X-GitHub-Login: natsukium
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Result of `nixpkgs-review pr 263981` run on x86_64-linux [1](https://github.com/Mic92/nixpkgs-review)

  2 packages failed to build:

- python310Packages.cachier
- python310Packages.cachier.dist

  6 packages built:

- python310Packages.pymongo-inmemory
- python310Packages.pymongo-inmemory.dist
- python311Packages.cachier
- python311Packages.cachier.dist
- python311Packages.pymongo-inmemory
- python311Packages.pymongo-inmemory.dist

The failure of cachier doesn't seem to be related to this PR.

Error Log
```
cachier> =================================== FAILURES ===================================
cachier> ___________________________ test_separate_processes ____________________________
cachier> 
cachier>     def test_separate_processes():
cachier>         test_args = ('python', 'tests/standalone_script.py')
cachier>         run_params = {'args': test_args, 'capture_output': True, 'text': True}
cachier>         run_process = functools.partial(subprocess.run, **run_params)
cachier>         result = run_process()
cachier>         assert result.stdout.strip() == 'two 2'
cachier>         start = time()
cachier>         result = run_process()
cachier>         end = time()
cachier>         assert result.stdout.strip() == 'two 2'
cachier> >       assert end - start < 3
cachier> E       assert (1698562597.2825892 - 1698562592.923848) < 3
cachier> 
cachier> tests/test_general.py:230: AssertionError
cachier> _______________________ test_error_throwing_func[False] ________________________
cachier> 
cachier> separate_files = False
cachier> 
cachier>     @pytest.mark.pickle
cachier>     @pytest.mark.parametrize('separate_files', [True, False])
cachier>     def test_error_throwing_func(separate_files):
cachier>         # with
cachier>         _error_throwing_func.count = 0
cachier>         _error_throwing_func_decorated = _get_decorated_func(
cachier>             _error_throwing_func,
cachier>             stale_after=timedelta(seconds=1),
cachier>             next_time=True,
cachier>             separate_files=separate_files,
cachier>         )
cachier>         _error_throwing_func_decorated.clear_cache()
cachier> >       res1 = _error_throwing_func_decorated(4)
cachier> 
cachier> tests/test_pickle_core.py:519: 
cachier> _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ 
cachier> cachier/core.py:312: in func_wrapper
cachier>     return _calc_entry(core, key, func, args, kwds)
cachier> cachier/core.py:75: in _calc_entry
cachier>     func_res = func(*args, **kwds)
cachier> _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ 
cachier> 
cachier> arg1 = 4
cachier> 
cachier>     def _error_throwing_func(arg1):
cachier>         if not hasattr(_error_throwing_func, 'count'):
cachier>             _error_throwing_func.count = 0
cachier>         _error_throwing_func.count += 1
cachier>         if _error_throwing_func.count > 1:
cachier> >           raise ValueError("Tiny Rick!")
cachier> E           ValueError: Tiny Rick!
cachier> 
cachier> tests/test_pickle_core.py:503: ValueError
```
