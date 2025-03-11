From: "gepbird" <gepbird@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/6] python312Packages.textual: 1.0.0 -> 2.1.2
Date: Tue, 11 Mar 2025 12:54:05 +0000
Message-ID: <382551.rc1989202929@nixpkgs.nixlore.dev>
In-Reply-To: <382551.rc1988601447@nixpkgs.nixlore.dev>
References: <382551@nixpkgs.nixlore.dev> <382551.rc1988601447@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/382551#discussion_r1989202929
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

These are the results of enabling these tests one by one:
test_update_highlight_query - FAIL
```console
textual> =================================== FAILURES ===================================                                                                                                                                                    
textual> _________________________ test_update_highlight_query __________________________                                                                                                                                                    
textual> [gw1] linux -- Python 3.12.9 /nix/store/bm0zc89iq0aml2afkqq5j7sy0ax7cwp6-python3-3.12.9/bin/python3.12                                                                                                                              
textual>                                                                                                                                                                                                                                     
textual>     @pytest.mark.syntax                                                                                                                                                                                                             
textual>     async def test_update_highlight_query():                                                                                                                                                                                        
textual>         app = TextAreaApp()                                                                                                                                                                                                         
textual>         async with app.run_test():                                                                                                                                                                                                  
textual>             text_area = app.query_one(TextArea)                                                                                                                                                                                     
textual>                                                                                                                                                                                                                                     
textual>             # Before registering the language, we have highlights as expected.                                                                                                                                                      
textual> >           assert len(text_area._highlights) > 0                                                                                                                                                                                   
textual> E           AssertionError: assert 0 > 0                                                                                                                                                                                            
textual> E            +  where 0 = len(defaultdict(<class 'list'>, {}))                                                                                                                                                                      
textual> E            +    where defaultdict(<class 'list'>, {}) = TextArea()._highlights                                                                                                                                                    
textual>                                                                                                                                                                                                                                     
textual> tests/text_area/test_languages.py:89: AssertionError                                                                                                                                                                                
textual> =============================== warnings summary ===============================                                                                                                                                                    
textual> tests/test_reactive.py::test_set_reactive                                                                                                                                                                                           
textual>   /nix/store/0jim3yqmcfrnwd7k0rr6zlzs34pnjf10-python3.12-pytest-8.3.4/lib/python3.12/site-packages/_pytest/unraisableexception.py:85: PytestUnraisableExceptionWarning: Exception ignored in: <coroutine object test_async_reactive_
watch_callbacks_go_on_the_watcher.<locals>.MyApp.callback at 0xffffed5bdb40>                                                                                                                                                                 
textual>                                                                                                                                                                                                                                     
textual>   Traceback (most recent call last):                                                                                                                                                                                                
textual>     File "<string>", line 1, in <lambda>                                                                                                                                                                                            
textual>   KeyError: '__import__'                                                                                                                                                                                                            
textual>                                                                                                                                                                                                                                     
textual>     warnings.warn(pytest.PytestUnraisableExceptionWarning(msg))                                                                                                                                                                     
textual>                                                                                                                                                                                                                                     
textual> -- Docs: https://docs.pytest.org/en/stable/how-to/capture-warnings.html                                                                                                                                                             
textual> =========================== short test summary info ============================                                                                                                                                                    
textual> FAILED tests/text_area/test_languages.py::test_update_highlight_query - AssertionError: assert 0 > 0                                                                                                                                
textual> = 1 failed, 2789 passed, 1 skipped, 4 xfailed, 1 warning in 265.73s (0:04:25) ==          
```
test_setting_unknown_language - FAIL
```console
textual> =================================== FAILURES ===================================                                                                                                                                                    
textual> ________________________ test_setting_unknown_language _________________________                                                                                                                                                    
textual> [gw1] linux -- Python 3.12.9 /nix/store/bm0zc89iq0aml2afkqq5j7sy0ax7cwp6-python3-3.12.9/bin/python3.12                                                                                                                              
textual>                                                                                                                                                                                                                                     
textual>     @pytest.mark.syntax                                                                                                                                                                                                             
textual>     async def test_setting_unknown_language():                                                                                                                                                                                      
textual>         app = TextAreaApp()                                                                                                                                                                                                         
textual>         async with app.run_test():                                                                                                                                                                                                  
textual>             text_area = app.query_one(TextArea)                                                                                                                                                                                     
textual>                                                                                                                                                                                                                                     
textual> >           with pytest.raises(LanguageDoesNotExist):                                                                                                                                                                               
textual> E           Failed: DID NOT RAISE <class 'textual.widgets._text_area.LanguageDoesNotExist'>                                                                                                                                         
textual> 
textual> tests/text_area/test_languages.py:59: Failed
textual> =============================== warnings summary ===============================
textual> tests/test_screen_modes.py::test_add_mode
textual>   <string>:6: RuntimeWarning: coroutine 'test_async_reactive_watch_callbacks_go_on_the_watcher.<locals>.MyApp.callback' was never awaited
textual>   Enable tracemalloc to get traceback where the object was allocated.
textual>   See https://docs.pytest.org/en/stable/how-to/capture-warnings.html#resource-warnings for more info.
textual> 
textual> -- Docs: https://docs.pytest.org/en/stable/how-to/capture-warnings.html
textual> =========================== short test summary info ============================
textual> FAILED tests/text_area/test_languages.py::test_setting_unknown_language - Failed: DID NOT RAISE <class 'textual.widgets._text_area.LanguageDoesNotExi...
textual> = 1 failed, 2789 passed, 1 skipped, 4 xfailed, 1 warning in 226.89s (0:03:46) ==
```
test_register_language - FAIL
```console
textual> =================================== FAILURES ===================================                                                                                                                                                    
textual> ____________________________ test_register_language ____________________________                                                                                                                                                    
textual> [gw1] linux -- Python 3.12.9 /nix/store/bm0zc89iq0aml2afkqq5j7sy0ax7cwp6-python3-3.12.9/bin/python3.12                                                                                                                              
textual>                                                                                                                                                                                                                                     
textual>     @pytest.mark.syntax                                                                                                                                                                                                             
textual>     async def test_register_language():                                                                                                                                                                                             
textual>         app = TextAreaApp()                                                                                                                                                                                                         
textual>                                                                                                                                                                                                                                     
textual>         async with app.run_test():                                                                                                                                                                                                  
textual>             text_area = app.query_one(TextArea)                                                                                                                                                                                     
textual>                                                                                                                                                                                                                                     
textual> >           from textual._tree_sitter import get_language                                                                                                                                                                           
textual> E           ImportError: cannot import name 'get_language' from 'textual._tree_sitter' (/nix/store/h9m963vjrpl3rg0rgzbq74b569nqnzcs-python3.12-textual-2.1.2/lib/python3.12/site-packages/textual/_tree_sitter.py)                  
textual>                                                                                                                                                                                                                                     
textual> tests/text_area/test_languages.py:70: ImportError                                                                                                                                                                                   
textual> =============================== warnings summary ===============================                                                                                                                                                    
textual> tests/test_screen_modes.py::test_remove_mode                                                                                                                                                                                        
textual>   /nix/store/bm0zc89iq0aml2afkqq5j7sy0ax7cwp6-python3-3.12.9/lib/python3.12/asyncio/events.py:36: RuntimeWarning: coroutine 'test_async_reactive_watch_callbacks_go_on_the_watcher.<locals>.MyApp.callback' was never awaited       
textual>     def __init__(self, callback, args, loop, context=None):                                                                                                                                                                         
textual>   Enable tracemalloc to get traceback where the object was allocated.                                                                                                                                                               
textual>   See https://docs.pytest.org/en/stable/how-to/capture-warnings.html#resource-warnings for more info.                                                                                                                               
textual>                                                                                                                                                                                                                                     
textual> -- Docs: https://docs.pytest.org/en/stable/how-to/capture-warnings.html                                                                                                                                                             
textual> =========================== short test summary info ============================                                                                                                                                                    
textual> FAILED tests/text_area/test_languages.py::test_register_language - ImportError: cannot import name 'get_language' from 'textual._tree_sitter' ...                                                                                   
textual> = 1 failed, 2789 passed, 1 skipped, 4 xfailed, 1 warning in 236.87s (0:03:56) == 
```
test_textual_env_var - FAIL
```console
textual> =================================== FAILURES ===================================                                                                                                                                                    
textual> _____________________________ test_textual_env_var _____________________________                                                                                                                                                    
textual> [gw3] linux -- Python 3.12.9 /nix/store/bm0zc89iq0aml2afkqq5j7sy0ax7cwp6-python3-3.12.9/bin/python3.12                                                                                                                              
textual>                                                                                                                                                                                                                                     
textual> monkeypatch = <_pytest.monkeypatch.MonkeyPatch object at 0xffffef12e300>                                                                                                                                                            
textual>                                                                                                                                                                                                                                     
textual>     def test_textual_env_var(monkeypatch):                                                                                                                                                                                          
textual>         monkeypatch.setenv("TEXTUAL", "")                                                                                                                                                                                           
textual>         app = App()                                                                                                                                                                                                                 
textual>         assert app.features == set()                                                                                                                                                                                                
textual>         assert app.devtools is None                                                                                                                                                                                                 
textual>         assert app.debug is False                                                                                                                                                                                                   
textual>                                                                                                                                                                                                                                     
textual>         monkeypatch.setenv("TEXTUAL", "devtools")                                                                                                                                                                                   
textual>         app = App()                                                                                                                                                                                                                 
textual>         assert app.features == {"devtools"}                                                                                                                                                                                         
textual> >       assert app.devtools is not None                                                                                                                                                                                             
textual> E       AssertionError: assert None is not None                                                                                                                                                                                     
textual> E        +  where None = App(title='App', classes={'-dark-mode'}, pseudo_classes={'dark', 'focus'}).devtools                                                                                                                        
textual>                                                                                                                                                                                                                                     
textual> tests/test_features.py:16: AssertionError                                                                                                                                                                                           
textual> =============================== warnings summary ===============================                                                                                                                                                    
textual> tests/test_screens.py::test_auto_focus_inheritance                                                                                                                                                                                  
textual>   /nix/store/48p5ylghi2wgjrpaskdh3f0a4skzgalz-python3.12-textual-2.1.2/lib/python3.12/site-packages/textual/dom.py:1202: RuntimeWarning: coroutine 'test_async_reactive_watch_callbacks_go_on_the_watcher.<locals>.MyApp.callback' w
as never awaited                                                                                                                                                                                                                             
textual>     add_node(node)                                                                                                                                                                                                                  
textual>   Enable tracemalloc to get traceback where the object was allocated.                                                                                                                                                               
textual>   See https://docs.pytest.org/en/stable/how-to/capture-warnings.html#resource-warnings for more info.                                                                                                                               
textual>                                                                                                                                                                                                                                     
textual> -- Docs: https://docs.pytest.org/en/stable/how-to/capture-warnings.html                                                                                                                                                             
textual> =========================== short test summary info ============================                                                                                                                                                    
textual> FAILED tests/test_features.py::test_textual_env_var - AssertionError: assert None is not None                                                                                                                                       
textual> = 1 failed, 2789 passed, 1 skipped, 4 xfailed, 1 warning in 387.20s (0:06:27) ==   
```
tests/snapshot_tests/test_snapshots.py - FAIL
```console
textual> ==================================== ERRORS ====================================                                                                                                                                                    
textual> ______________ ERROR at setup of test_grid_layout_basic_overflow _______________                                                                                                                                                    
textual> [gw3] linux -- Python 3.12.9 /nix/store/bm0zc89iq0aml2afkqq5j7sy0ax7cwp6-python3-3.12.9/bin/python3.12                                                                                                                              
textual> file /build/source/tests/snapshot_tests/test_snapshots.py, line 75                                                                                                                                                                  
textual>   def test_grid_layout_basic_overflow(snap_compare):                                                                                                                                                                                
textual> E       fixture 'snap_compare' not found                                                                                                                                                                                            
textual> >       available fixtures: _session_event_loop, _syrupy_apply_ide_patches, aiohttp_client, aiohttp_client_cls, aiohttp_raw_server, aiohttp_server, cache, capfd, capfdbinary, caplog, capsys, capsysbinary, doctest_namespace, even
t_loop, event_loop_policy, monkeypatch, pytestconfig, record_property, record_testsuite_property, record_xml_attribute, recwarn, snapshot, testrun_uid, tests/snapshot_tests/test_snapshots.py::<event_loop>, tests/snapshot_tests::<event_lo
op>, time_machine, tmp_path, tmp_path_factory, tmpdir, tmpdir_factory, unused_tcp_port, unused_tcp_port_factory, unused_udp_port, unused_udp_port_factory, worker_id                                                                         
textual> >       use 'pytest --fixtures [testpath]' for help on them.                                                                                                                                                                        
textual>                                                                                                                                                                                                                                     
textual> /build/source/tests/snapshot_tests/test_snapshots.py:75                                                                                                                                                                             
textual> ___________________ ERROR at setup of test_horizontal_layout ___________________                                                                                                                                                    
textual> [gw3] linux -- Python 3.12.9 /nix/store/bm0zc89iq0aml2afkqq5j7sy0ax7cwp6-python3-3.12.9/bin/python3.12                                                                                                                              
textual> file /build/source/tests/snapshot_tests/test_snapshots.py, line 87                                                                                                                                                                  
textual>   def test_horizontal_layout(snap_compare):                                                                                                                                                                                         
textual> E       fixture 'snap_compare' not found                                                                                                                                                                                            
textual> >       available fixtures: _session_event_loop, _syrupy_apply_ide_patches, aiohttp_client, aiohttp_client_cls, aiohttp_raw_server, aiohttp_server, cache, capfd, capfdbinary, caplog, capsys, capsysbinary, doctest_namespace, even
t_loop, event_loop_policy, monkeypatch, pytestconfig, record_property, record_testsuite_property, record_xml_attribute, recwarn, snapshot, testrun_uid, tests/snapshot_tests/test_snapshots.py::<event_loop>, tests/snapshot_tests::<event_lo
op>, time_machine, tmp_path, tmp_path_factory, tmpdir, tmpdir_factory, unused_tcp_port, unused_tcp_port_factory, unused_udp_port, unused_udp_port_factory, worker_id                                                                         
textual> >       use 'pytest --fixtures [testpath]' for help on them.                                                                                                                                                                        
textual>                                                                                                                                                                                                                                     
textual> /build/source/tests/snapshot_tests/test_snapshots.py:87                    

# long output emitted

textual> ERROR tests/snapshot_tests/test_snapshots.py::test_scrollbar_background_with_opacity                                                                                                                                                
textual> ERROR tests/snapshot_tests/test_snapshots.py::test_select_refocus                                                                                                                                                                   
textual> ERROR tests/snapshot_tests/test_snapshots.py::test_dock_align                                                                                                                                                                       
textual> ERROR tests/snapshot_tests/test_snapshots.py::test_arbitrary_selection_double_cell                                                                                                                                                  
textual> ERROR tests/snapshot_tests/test_snapshots.py::test_markup
textual> ERROR tests/snapshot_tests/test_snapshots.py::test_no_wrap
textual> ERROR tests/snapshot_tests/test_snapshots.py::test_collapsible_datatable
textual> ERROR tests/snapshot_tests/test_snapshots.py::test_overflow
textual> ERROR tests/snapshot_tests/test_snapshots.py::test_empty_option_list
textual> ERROR tests/snapshot_tests/test_snapshots.py::test_static_markup
textual> ERROR tests/snapshot_tests/test_snapshots.py::test_option_list_wrapping
textual> ERROR tests/snapshot_tests/test_snapshots.py::test_add_separator
textual> ERROR tests/snapshot_tests/test_snapshots.py::test_focus_within_transparent
textual> ERROR tests/snapshot_tests/test_snapshots.py::test_auto_in_auto
textual> ERROR tests/snapshot_tests/test_snapshots.py::test_auto_rich_log_width
textual> ERROR tests/snapshot_tests/test_snapshots.py::test_visual_tooltip
textual> ERROR tests/snapshot_tests/test_snapshots.py::test_panel_border_title_colors
textual> = 2789 passed, 4 skipped, 4 xfailed, 1 warning, 379 errors in 445.84s (0:07:25) =
```
tests/test_focus.py - PASS
This is marked as flaky. I'll try to reproduce the failure, if I'm unable to, I'll find out when did it got fixed.

test_auto_refresh - PASS
This is marked as flaky. I'll try to reproduce the failure, if I'm unable to, I'll find out when did it got fixed.

test_cursor_page_up - PASS
Probably fixed, I'll find out from when.

test_cursor_page_down - PASS
Probably fixed, I'll find out from when.
