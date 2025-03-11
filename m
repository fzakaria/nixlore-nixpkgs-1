From: "gepbird" <gepbird@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/6] python312Packages.textual: 1.0.0 -> 2.1.2
Date: Tue, 11 Mar 2025 14:01:39 +0000
Message-ID: <382551.rc1989350308@nixpkgs.nixlore.dev>
In-Reply-To: <382551.rc1988601447@nixpkgs.nixlore.dev>
References: <382551@nixpkgs.nixlore.dev> <382551.rc1988601447@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/382551#discussion_r1989350308
X-GitHub-Login: gepbird
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/textual/default.nix b/pkgs/development/python-modules/textual/default.nix
> @@ -87,6 +87,9 @@ buildPythonPackage rec {
>        # https://github.com/Textualize/textual/issues/5449
>        "test_setting_unknown_language"
>        "test_update_highlight_query"
> +
> +      # Flaky, depends on CPU load
> +      "test_auto_refresh"
>      ]
>      ++ lib.optionals (pythonAtLeast "3.13") [

`test_cursor_page_up` and `test_cursor_page_down` was fixed when the related issue was closed for the second time, in 2.0.0

`tests/test_focus.py` is failing for the 2nd and 3rd time with different tests:
run number 2
```console
# long output emitted

textual> tests/test_focus.py:48:                                                                                                                                                                                                             
textual> _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _                                                                                                                                                     
textual> /nix/store/hl4jqravl7nps5h0j8wfcpkklh1wvs04-python3.12-textual-2.1.2/lib/python3.12/site-packages/textual/app.py:2668: in push_screen                                                                                               
textual>     future: asyncio.Future[ScreenResultType] = asyncio.Future()                                                                                                                                                                     
textual> _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _                                                                                                                                                     
textual>                                                                                                                                                                                                                                     
textual> self = <asyncio.unix_events._UnixDefaultEventLoopPolicy object at 0x7fffef1e8aa0>                                                                                                                                                   
textual>                                                                                                                                                                                                                                     
textual>     def get_event_loop(self):                                                                                                                                                                                                       
textual>         """Get the event loop for the current context.                                                                                                                                                                              
textual>                                                                                                                                                                                                                                     
textual>         Returns an instance of EventLoop or raises an exception.                                                                                                                                                                    
textual>         """                                                                                                                                                                                                                         
textual>         if (self._local._loop is None and                                                                                                                                                                                           
textual>                 not self._local._set_called and                                                                                                                                                                                     
textual>                 threading.current_thread() is threading.main_thread()):                                                                                                                                                             
textual>             stacklevel = 2                                                                                                                                                                                                          
textual>             try:                                                                                                                                                                                                                    
textual>                 f = sys._getframe(1)                                                                                                                                                                                                
textual>             except AttributeError:                                                                                                                                                                                                  
textual>                 pass                                                                                                                                                                                                                
textual>             else:                                                                                                                                                                                                                   
textual>                 # Move up the call stack so that the warning is attached                                                                                                                                                            
textual>                 # to the line outside asyncio itself.                                                                                                                                                                               
textual>                 while f:                                                                                                                                                                                                            
textual>                     module = f.f_globals.get('__name__')                                                                                                                                                                            
textual>                     if not (module == 'asyncio' or module.startswith('asyncio.')):                                                                                                                                                  
textual>                         break                                                                                                                                                                                                       
textual>                     f = f.f_back                                                                                                                                                                                                    
textual>                     stacklevel += 1                                                                                                                                                                                                 
textual>             import warnings                                                                                                                                                                                                         
textual>             warnings.warn('There is no current event loop',                                                                                                                                                                         
textual>                           DeprecationWarning, stacklevel=stacklevel)                                                                                                                                                                
textual>             self.set_event_loop(self.new_event_loop())                                                                                                                                                                              
textual>                                                                                                                                                                                                                                     
textual>         if self._local._loop is None:                                                                                                                                                                                               
textual> >           raise RuntimeError('There is no current event loop in thread %r.'                                                                                                                                                       
textual>                                % threading.current_thread().name)                                                                                                                                                                   
textual> E           RuntimeError: There is no current event loop in thread 'MainThread'.                                                                                                                                                    
textual>                                                                                                                                                                                                                                     
textual> /nix/store/26yi95240650jxp5dj78xzch70i1kzlz-python3-3.12.9/lib/python3.12/asyncio/events.py:702: RuntimeError                                                                                                                       
textual> =============================== warnings summary ===============================                             
textual> tests/test_screen_modes.py::test_screen_stack_preserved                                                      
textual>   /nix/store/hl4jqravl7nps5h0j8wfcpkklh1wvs04-python3.12-textual-2.1.2/lib/python3.12/site-packages/textual/cache.py:226: RuntimeWarning: coroutine 'test_async_reactive_watch_callbacks_go_on_the_watcher.<locals>.MyApp.callback' was never awaited
textual>     def __init__(self, maxsize: int) -> None:                                                                
textual>   Enable tracemalloc to get traceback where the object was allocated.                                        
textual>   See https://docs.pytest.org/en/stable/how-to/capture-warnings.html#resource-warnings for more info.                                                                                                                               
textual>                                                   
textual> -- Docs: https://docs.pytest.org/en/stable/how-to/capture-warnings.html                                      
textual> =========================== short test summary info ============================                             
textual> FAILED tests/test_focus.py::test_focus_chain - RuntimeError: There is no current event loop in thread 'MainThread'.                                                                                                                 
textual> ERROR tests/test_focus.py::test_focus_next_and_previous - RuntimeError: There is no current event loop in thread 'MainThread'.                                                                                                      
textual> = 1 failed, 2805 passed, 1 skipped, 4 xfailed, 1 warning, 1 error in 71.23s (0:01:11) =   
```
run number 2
```console
# long output emitted

textual> tests/test_focus.py:194:                                                                                                                                                                                                                                                                                                                                                          
textual> _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _                                                                                                                                                                                                                                                                                                   
textual> /nix/store/rcy2x7g1202b44rax009627jvp7ky6im-python3.13-textual-2.1.2/lib/python3.13/site-packages/textual/app.py:2668: in push_screen                                                                                                                                                                                                                                             
textual>     future: asyncio.Future[ScreenResultType] = asyncio.Future()                                                                                                                                                                                                                                                                                                                   
textual> _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _                                                                                                                                                                                                                                                                                                   
textual>                                                                                                                                                                                                                                                                                                                                                                                   
textual> self = <asyncio.unix_events._UnixDefaultEventLoopPolicy object at 0x7fffeec4ee40>                                                                                                                                                                                                                                                                                                 
textual>                                                                                                                                                                                                                                                                                                                                                                                   
textual>     def get_event_loop(self):                                                                                                                                                                                                       
textual>         """Get the event loop for the current context.                                                                                                                                                                              
textual>                                                                                                                                                                                                                                     
textual>         Returns an instance of EventLoop or raises an exception.                                                                                                                                                                    
textual>         """                                                                                                                                                                                                                         
textual>         if (self._local._loop is None and                                                                                                                                                                                           
textual>                 not self._local._set_called and                                                                                                                                                                                     
textual>                 threading.current_thread() is threading.main_thread()):                                                                                                                                                             
textual>             stacklevel = 2                                                                                                                                                                                                          
textual>             try:                                                                                                                                                                                                                    
textual>                 f = sys._getframe(1)                                                                                                                                                                                                
textual>             except AttributeError:                                                                                                                                                                                                  
textual>                 pass                                                                                                                                                                                                                
textual>             else:                                                                                                                                                                                                                   
textual>                 # Move up the call stack so that the warning is attached                                                                                                                                                            
textual>                 # to the line outside asyncio itself.                                                                                                                                                                               
textual>                 while f:                                                                                                                                                                                                            
textual>                     module = f.f_globals.get('__name__')                                                                                                                                                                            
textual>                     if not (module == 'asyncio' or module.startswith('asyncio.')):                                                                                                                                                  
textual>                         break                                                                                                                                                                                                       
textual>                     f = f.f_back                                                                                                                                                                                                    
textual>                     stacklevel += 1                                                                                                                                                                                                 
textual>             import warnings                                                                                                                                                                                                         
textual>             warnings.warn('There is no current event loop',                                                                                                                                                                         
textual>                           DeprecationWarning, stacklevel=stacklevel)                                                                                                                                                                
textual>             self.set_event_loop(self.new_event_loop())                                                                                                                                                                              
textual>                                                                                                                                                                                                                                     
textual>         if self._local._loop is None:                                                                                                                                                                                               
textual> >           raise RuntimeError('There is no current event loop in thread %r.'                                                                                                                                                       
textual>                                % threading.current_thread().name)                                                                                                                                                                   
textual> E           RuntimeError: There is no current event loop in thread 'MainThread'.                                                                                                                                                    
textual>                                                                                                                                                                                                                                     
textual> /nix/store/1rp7i946hi7fa2wwx2f66w9jsqjh4n08-python3-3.13.2/lib/python3.13/asyncio/events.py:716: RuntimeError                                                                                                                       
textual> =============================== warnings summary ===============================                                                                                                                                                    
textual> tests/test_screen_modes.py::test_mode_setup                                                                                                                                                                                         
textual>   /nix/store/9qz6zg66v1pb8x88zm0phbk9prd315l6-python3.13-pytest-8.3.4/lib/python3.13/site-packages/_pytest/unraisableexception.py:85: PytestUnraisableExceptionWarning: Exception ignored in: <coroutine object test_async_reactive_watch_callbacks_go_on_the_watcher.<locals>.MyApp.callback at 0x7fffee9dc400>
textual>                                                                                                                                                                                                                                     
textual>   Traceback (most recent call last):                                                                                                                                                                                                
textual>     File "<string>", line 1, in <lambda>                                                                                                                                                                                            
textual>       import sys;exec(eval(sys.stdin.readline()))                                                                                                                                                                                   
textual>                                              ^^^^                                                                                                                                                                                   
textual>   KeyError: '__import__'                                                                                                                                                                                                            
textual>                                                                                                                                                                                                                                     
textual>     warnings.warn(pytest.PytestUnraisableExceptionWarning(msg))                                                                                                                                                                     
textual>                                                                                                                                                                                                                                     
textual> -- Docs: https://docs.pytest.org/en/stable/how-to/capture-warnings.html                                                                                                                                                             
textual> =========================== short test summary info ============================                                                                                                                                                    
textual> FAILED tests/test_focus.py::test_focus_chain - RuntimeError: There is no current event loop in thread 'MainThread'.                                                                                                                 
textual> FAILED tests/test_focus.py::test_allow_focus - RuntimeError: There is no current event loop in thread 'MainThread'.                                                                                                                 
textual> FAILED tests/test_focus.py::test_focus_next_and_previous_with_type_selector_without_self - RuntimeError: There is no current event loop in thread 'MainThread'.                                                                     
textual> ERROR tests/test_focus.py::test_focus_next_and_previous_with_str_selector - RuntimeError: There is no current event loop in thread 'MainThread'.                                                                                    
textual> = 3 failed, 2799 passed, 1 skipped, 4 xfailed, 1 warning, 1 error in 67.14s (0:01:07) =                                                                    
```
`test_auto_refresh` only failed once for me previously, I can't reproduce it with `stress`, and given that it didn't cause any issues for other people for 2 years, I'll enable this test.
