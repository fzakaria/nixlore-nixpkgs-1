From: "ToasterUwU" <ToasterUwU@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Build failure: python3.11-mss
Date: Mon, 06 Jan 2025 13:35:42 +0000
Message-ID: <371443@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/371443
X-GitHub-Login: ToasterUwU
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## Steps To Reproduce

Steps to reproduce the behavior:

1. build *python3.11-mss*

## Build log

Build Log
```
Sourcing python-remove-tests-dir-hook
Sourcing python-catch-conflicts-hook.sh
Sourcing python-remove-bin-bytecode-hook.sh
Sourcing pypa-build-hook
Using pypaBuildPhase
Sourcing python-runtime-deps-check-hook
Using pythonRuntimeDepsCheckHook
Sourcing pypa-install-hook
Using pypaInstallPhase
Sourcing python-imports-check-hook.sh
Using pythonImportsCheckPhase
Sourcing python-namespaces-hook
Sourcing python-catch-conflicts-hook.sh
Running phase: unpackPhase
@nix { "action": "setPhase", "phase": "unpackPhase" }
unpacking source archive /nix/store/b96qiqqi3s9nk061jkvwg8whi6d7wm6k-mss-10.0.0.tar.gz
source root is mss-10.0.0
setting SOURCE_DATE_EPOCH to timestamp 1580601600 of file mss-10.0.0/src/tests/third_party/test_pil.py
Running phase: patchPhase
@nix { "action": "setPhase", "phase": "patchPhase" }
applying patch /nix/store/l6ki4yaz0hm625if23ccr6bd142l7b4g-linux-paths.patch
patching file src/mss/linux.py
Hunk #1 succeeded at 189 (offset 4 lines).
Running phase: updateAutotoolsGnuConfigScriptsPhase
@nix { "action": "setPhase", "phase": "updateAutotoolsGnuConfigScriptsPhase" }
Running phase: configurePhase
@nix { "action": "setPhase", "phase": "configurePhase" }
no configure script, doing nothing
Running phase: buildPhase
@nix { "action": "setPhase", "phase": "buildPhase" }
Executing pypaBuildPhase
Creating a wheel...
pypa build flags: --no-isolation --outdir dist/ --wheel
* Getting build dependencies for wheel...
* Building wheel...
Successfully built mss-10.0.0-py3-none-any.whl
Finished creating a wheel...
Finished executing pypaBuildPhase
Running phase: pythonRuntimeDepsCheckHook
@nix { "action": "setPhase", "phase": "pythonRuntimeDepsCheckHook" }
Executing pythonRuntimeDepsCheck
Checking runtime dependencies for mss-10.0.0-py3-none-any.whl
Finished executing pythonRuntimeDepsCheck
Running phase: installPhase
@nix { "action": "setPhase", "phase": "installPhase" }
Executing pypaInstallPhase
Successfully installed mss-10.0.0-py3-none-any.whl
Finished executing pypaInstallPhase
Running phase: pythonOutputDistPhase
@nix { "action": "setPhase", "phase": "pythonOutputDistPhase" }
Executing pythonOutputDistPhase
Finished executing pythonOutputDistPhase
Running phase: fixupPhase
@nix { "action": "setPhase", "phase": "fixupPhase" }
shrinking RPATHs of ELF executables and libraries in /nix/store/zkpjcfk1laywpk76hgjrp3cky7yma0ff-python3.11-mss-10.0.0
checking for references to /build/ in /nix/store/zkpjcfk1laywpk76hgjrp3cky7yma0ff-python3.11-mss-10.0.0...
patching script interpreter paths in /nix/store/zkpjcfk1laywpk76hgjrp3cky7yma0ff-python3.11-mss-10.0.0
stripping (with command strip and flags -S -p) in  /nix/store/zkpjcfk1laywpk76hgjrp3cky7yma0ff-python3.11-mss-10.0.0/lib /nix/store/zkpjcfk1laywpk76hgjrp3cky7yma0ff-python3.11-mss-10.0.0/bin
shrinking RPATHs of ELF executables and libraries in /nix/store/l30cmwgml1j4irivfkcz9ralpw1d4lal-python3.11-mss-10.0.0-dist
checking for references to /build/ in /nix/store/l30cmwgml1j4irivfkcz9ralpw1d4lal-python3.11-mss-10.0.0-dist...
patching script interpreter paths in /nix/store/l30cmwgml1j4irivfkcz9ralpw1d4lal-python3.11-mss-10.0.0-dist
Rewriting #!/nix/store/0flj08i381bfdfbrly8sk6vs36lfrhnb-python3-3.11.11/bin/python3.11 to #!/nix/store/0flj08i381bfdfbrly8sk6vs36lfrhnb-python3-3.11.11
wrapping `/nix/store/zkpjcfk1laywpk76hgjrp3cky7yma0ff-python3.11-mss-10.0.0/bin/mss'...
Executing pythonRemoveTestsDir
Finished executing pythonRemoveTestsDir
Running phase: installCheckPhase
@nix { "action": "setPhase", "phase": "installCheckPhase" }
============================= test session starts ==============================
platform linux -- Python 3.11.11, pytest-8.3.3, pluggy-1.5.0 -- /nix/store/0flj08i381bfdfbrly8sk6vs36lfrhnb-python3-3.11.11/bin/python3.11
cachedir: .pytest_cache
rootdir: /build/mss-10.0.0
configfile: pyproject.toml
plugins: cov-nixpkgs-stub-1.0.0
collecting ... ^Mcollecting 23 items                                                            ^Mcollected 73 items / 7 deselected / 3 skipped / 66 selected                    

src/tests/test_bgra_to_rgb.py::test_bad_length PASSED                    [  1%]
src/tests/test_bgra_to_rgb.py::test_good_types PASSED                    [  3%]
src/tests/test_cls_image.py::test_custom_cls_image PASSED                [  4%]
src/tests/test_find_monitors.py::test_get_monitors FAILED                [  6%]
src/tests/test_find_monitors.py::test_keys_aio PASSED                    [  7%]
src/tests/test_find_monitors.py::test_keys_monitor_1 PASSED              [  9%]
src/tests/test_find_monitors.py::test_dimensions FAILED                  [ 10%]
src/tests/test_get_pixels.py::test_grab_monitor PASSED                   [ 12%]
src/tests/test_get_pixels.py::test_grab_part_of_screen PASSED            [ 13%]
src/tests/test_get_pixels.py::test_get_pixel PASSED                      [ 15%]
src/tests/test_gnu_linux.py::test_factory_systems PASSED                 [ 16%]
src/tests/test_gnu_linux.py::test_arg_display PASSED                     [ 18%]
src/tests/test_gnu_linux.py::test_bad_display_structure PASSED           [ 19%]
src/tests/test_gnu_linux.py::test_no_xlib_library PASSED                 [ 21%]
src/tests/test_gnu_linux.py::test_no_xrandr_extension PASSED             [ 22%]
src/tests/test_gnu_linux.py::test_xrandr_extension_exists_but_is_not_enabled PASSED [ 24%]
src/tests/test_gnu_linux.py::test_unsupported_depth PASSED               [ 25%]
src/tests/test_gnu_linux.py::test_region_out_of_monitor_bounds PASSED    [ 27%]
src/tests/test_gnu_linux.py::test__is_extension_enabled_unknown_name PASSED [ 28%]
src/tests/test_gnu_linux.py::test_missing_fast_function_for_monitor_details_retrieval FAILED [ 30%]
src/tests/test_gnu_linux.py::test_with_cursor FAILED                     [ 31%]
src/tests/test_gnu_linux.py::test_with_cursor_but_not_xfixes_extension_found PASSED [ 33%]
src/tests/test_gnu_linux.py::test_with_cursor_failure PASSED             [ 34%]
src/tests/test_implementation.py::test_incomplete_class[MSS0] PASSED     [ 36%]
src/tests/test_implementation.py::test_incomplete_class[MSS1] PASSED     [ 37%]
src/tests/test_implementation.py::test_incomplete_class[MSS2] PASSED     [ 39%]
src/tests/test_implementation.py::test_bad_monitor PASSED                [ 40%]
src/tests/test_implementation.py::test_repr PASSED                       [ 42%]
src/tests/test_implementation.py::test_factory PASSED                    [ 43%]
src/tests/test_implementation.py::test_entry_point[False] PASSED         [ 45%]
src/tests/test_implementation.py::test_entry_point[True] PASSED          [ 46%]
src/tests/test_implementation.py::test_entry_point_error[False] PASSED   [ 48%]
src/tests/test_implementation.py::test_entry_point_error[True] PASSED    [ 50%]
src/tests/test_implementation.py::test_entry_point_with_no_argument PASSED [ 51%]
src/tests/test_implementation.py::test_thread_safety PASSED              [ 53%]
src/tests/test_macos.py::test_repr SKIPPED (unconditional skip)          [ 54%]
src/tests/test_macos.py::test_implementation SKIPPED (unconditional
skip)                                                                    [ 56%]
src/tests/test_save.py::test_at_least_2_monitors PASSED                  [ 57%]
src/tests/test_save.py::test_files_exist PASSED                          [ 59%]
src/tests/test_save.py::test_callback PASSED                             [ 60%]
src/tests/test_save.py::test_output_format_simple PASSED                 [ 62%]
src/tests/test_save.py::test_output_format_positions_and_sizes PASSED    [ 63%]
src/tests/test_save.py::test_output_format_date_simple PASSED            [ 65%]
src/tests/test_save.py::test_output_format_date_custom PASSED            [ 66%]
src/tests/test_tools.py::test_bad_compression_level PASSED               [ 68%]
src/tests/test_tools.py::test_compression_level PASSED                   [ 69%]
src/tests/test_tools.py::test_compression_levels[0-547191069e78eef1c5899f12c256dd549b1338e67c5cd26a7cbd1fc5a71b83aa] PASSED [ 71%]
src/tests/test_tools.py::test_compression_levels[1-841665ec73b641dfcafff5130b497f5c692ca121caeb06b1d002ad3de5c77321] PASSED [ 72%]
src/tests/test_tools.py::test_compression_levels[2-b11107163207f68f36294deb3f8e6b6a5a11399a532917bdd59d1d5f1117d4d0] PASSED [ 74%]
src/tests/test_tools.py::test_compression_levels[3-31278bad8c1c077c715ac4f3b497694a323a71a87c5ff8bdc7600a36bd8d8c96] PASSED [ 75%]
src/tests/test_tools.py::test_compression_levels[4-8f7237e1394d9ddc71fcb1fa4a2c2953087562ef6eac85d32d8154b61b287fb0] PASSED [ 77%]
src/tests/test_tools.py::test_compression_levels[5-83a55f161bad2d511b222dcd32059c9adf32c3238b65f9aa576f19bc0a6c8fec] PASSED [ 78%]
src/tests/test_tools.py::test_compression_levels[6-ee1b645cc989cbfc48e613b395a929d3d79a922b77b9b38e46647ff6f74acef5] PASSED [ 80%]
src/tests/test_tools.py::test_compression_levels[7-85f8d1b01cef926c111b194229bd6c01e2a65b18b4dd902293698e6de8f4e9ac] PASSED [ 81%]
src/tests/test_tools.py::test_compression_levels[8-85f8d1b01cef926c111b194229bd6c01e2a65b18b4dd902293698e6de8f4e9ac] PASSED [ 83%]
src/tests/test_tools.py::test_compression_levels[9-85f8d1b01cef926c111b194229bd6c01e2a65b18b4dd902293698e6de8f4e9ac] PASSED [ 84%]
src/tests/test_tools.py::test_output_file PASSED                         [ 86%]
src/tests/test_tools.py::test_output_raw_bytes PASSED                    [ 87%]
src/tests/test_windows.py::test_implementation SKIPPED (unconditional
skip)                                                                    [ 89%]
src/tests/test_windows.py::test_region_caching SKIPPED (unconditional
skip)                                                                    [ 90%]
src/tests/test_windows.py::test_region_not_caching SKIPPED               [ 92%]
src/tests/test_windows.py::test_thread_safety SKIPPED (unconditional
skip)                                                                    [ 93%]
src/tests/test_windows.py::test_thread_safety_regions SKIPPED            [ 95%]
src/tests/third_party/test_pil.py::test_pil PASSED                       [ 96%]
src/tests/third_party/test_pil.py::test_pil_bgra PASSED                  [ 98%]
src/tests/third_party/test_pil.py::test_pil_not_16_rounded PASSED        [100%]

=================================== FAILURES ===================================
______________________________ test_get_monitors _______________________________

    def test_get_monitors() -> None:
>       with mss(display=os.getenv("DISPLAY")) as sct:


src/tests/test_find_monitors.py:11: 
_ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ 
src/mss/factory.py:32: in mss
    return linux.MSS(**kwargs)
        kwargs     = {'display': ':99'}
        linux      = <module 'mss.linux' from '/build/mss-10.0.0/src/mss/linux.py'>
        os_        = 'linux'
_ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ 

self = <mss.linux.MSS object at 0x7ffff5d87340>, kwargs = {'display': ':99'}
display = b':99', msg = "Unable to open display: b':99'."

    def __init__(self, /, **kwargs: Any) -> None:
        """GNU/Linux initialisations."""
        super().__init__(**kwargs)
    
        # Available thread-specific variables
        self._handles = local()
        self._handles.display = None
        self._handles.drawable = None
        self._handles.original_error_handler = None
        self._handles.root = None
    
        display = kwargs.get("display", b"")
        if not display:
            try:
                display = os.environ["DISPLAY"].encode("utf-8")
            except KeyError:
                msg = "$DISPLAY not set."
                raise ScreenShotError(msg) from None
    
        if not isinstance(display, bytes):
            display = display.encode("utf-8")
    
        if b":" not in display:
            msg = f"Bad display value: {display!r}."
            raise ScreenShotError(msg)
    
        if not _X11:
            msg = "No X11 library found."
            raise ScreenShotError(msg)
        self.xlib = cdll.LoadLibrary(_X11)
    
        if not _XRANDR:
            msg = "No Xrandr extension found."
            raise ScreenShotError(msg)
        self.xrandr = cdll.LoadLibrary(_XRANDR)
    
        if self.with_cursor:
            if _XFIXES:
                self.xfixes = cdll.LoadLibrary(_XFIXES)
            else:
                self.with_cursor = False
    
        self._set_cfunctions()
    
        # Install the error handler to prevent interpreter crashes: any error will raise a ScreenShotError exception
        self._handles.original_error_handler = self.xlib.XSetErrorHandler(_error_handler)
    
        self._handles.display = self.xlib.XOpenDisplay(display)
        if not self._handles.display:
            msg = f"Unable to open display: {display!r}."
>           raise ScreenShotError(msg)
E           mss.exception.ScreenShotError: Unable to open display: b':99'.

__class__  = <class 'mss.linux.MSS'>
display    = b':99'
kwargs     = {'display': ':99'}
msg        = "Unable to open display: b':99'."
self       = <mss.linux.MSS object at 0x7ffff5d87340>

src/mss/linux.py:319: ScreenShotError
_______________________________ test_dimensions ________________________________

    def test_dimensions() -> None:
>       with mss(display=os.getenv("DISPLAY")) as sct:


src/tests/test_find_monitors.py:34: 
_ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ 
src/mss/factory.py:32: in mss
    return linux.MSS(**kwargs)
        kwargs     = {'display': ':99'}
        linux      = <module 'mss.linux' from '/build/mss-10.0.0/src/mss/linux.py'>
        os_        = 'linux'
_ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ 

self = <mss.linux.MSS object at 0x7ffff5c0f3a0>, kwargs = {'display': ':99'}
display = b':99', msg = "Unable to open display: b':99'."

    def __init__(self, /, **kwargs: Any) -> None:
        """GNU/Linux initialisations."""
        super().__init__(**kwargs)
    
        # Available thread-specific variables
        self._handles = local()
        self._handles.display = None
        self._handles.drawable = None
        self._handles.original_error_handler = None
        self._handles.root = None
    
        display = kwargs.get("display", b"")
        if not display:
            try:
                display = os.environ["DISPLAY"].encode("utf-8")
            except KeyError:
                msg = "$DISPLAY not set."
                raise ScreenShotError(msg) from None
    
        if not isinstance(display, bytes):
            display = display.encode("utf-8")
    
        if b":" not in display:
            msg = f"Bad display value: {display!r}."
            raise ScreenShotError(msg)
    
        if not _X11:
            msg = "No X11 library found."
            raise ScreenShotError(msg)
        self.xlib = cdll.LoadLibrary(_X11)
    
        if not _XRANDR:
            msg = "No Xrandr extension found."
            raise ScreenShotError(msg)
        self.xrandr = cdll.LoadLibrary(_XRANDR)
    
        if self.with_cursor:
            if _XFIXES:
                self.xfixes = cdll.LoadLibrary(_XFIXES)
            else:
                self.with_cursor = False
    
        self._set_cfunctions()
    
        # Install the error handler to prevent interpreter crashes: any error will raise a ScreenShotError exception
        self._handles.original_error_handler = self.xlib.XSetErrorHandler(_error_handler)
    
        self._handles.display = self.xlib.XOpenDisplay(display)
        if not self._handles.display:
            msg = f"Unable to open display: {display!r}."
>           raise ScreenShotError(msg)
E           mss.exception.ScreenShotError: Unable to open display: b':99'.

__class__  = <class 'mss.linux.MSS'>
display    = b':99'
kwargs     = {'display': ':99'}
msg        = "Unable to open display: b':99'."
self       = <mss.linux.MSS object at 0x7ffff5c0f3a0>

src/mss/linux.py:319: ScreenShotError
___________ test_missing_fast_function_for_monitor_details_retrieval ___________

display = ':0'

    def test_missing_fast_function_for_monitor_details_retrieval(display: str) -> None:
        with mss.mss(display=display) as sct:
            assert isinstance(sct, mss.linux.MSS)  # For Mypy
            assert hasattr(sct.xrandr, "XRRGetScreenResourcesCurrent")
            screenshot_with_fast_fn = sct.grab(sct.monitors[1])
    
        assert set(screenshot_with_fast_fn.rgb) == {0}
    
>       with mss.mss(display=display) as sct:

display    = ':0'
screenshot_with_fast_fn = <ScreenShot pos=0,0 size=200x200>
sct        = <mss.linux.MSS object at 0x7ffff5d6dd80>

src/tests/test_gnu_linux.py:144: 
_ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ 
src/mss/factory.py:32: in mss
    return linux.MSS(**kwargs)
        kwargs     = {'display': ':0'}
        linux      = <module 'mss.linux' from '/build/mss-10.0.0/src/mss/linux.py'>
        os_        = 'linux'
_ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ 

self = <mss.linux.MSS object at 0x7ffff5ba0880>, kwargs = {'display': ':0'}
display = b':0', msg = "Unable to open display: b':0'."

    def __init__(self, /, **kwargs: Any) -> None:
        """GNU/Linux initialisations."""
        super().__init__(**kwargs)
    
        # Available thread-specific variables
        self._handles = local()
        self._handles.display = None
        self._handles.drawable = None
        self._handles.original_error_handler = None
        self._handles.root = None
    
        display = kwargs.get("display", b"")
        if not display:
            try:
                display = os.environ["DISPLAY"].encode("utf-8")
            except KeyError:
                msg = "$DISPLAY not set."
                raise ScreenShotError(msg) from None
    
        if not isinstance(display, bytes):
            display = display.encode("utf-8")
    
        if b":" not in display:
            msg = f"Bad display value: {display!r}."
            raise ScreenShotError(msg)
    
        if not _X11:
            msg = "No X11 library found."
            raise ScreenShotError(msg)
        self.xlib = cdll.LoadLibrary(_X11)
    
        if not _XRANDR:
            msg = "No Xrandr extension found."
            raise ScreenShotError(msg)
        self.xrandr = cdll.LoadLibrary(_XRANDR)
    
        if self.with_cursor:
            if _XFIXES:
                self.xfixes = cdll.LoadLibrary(_XFIXES)
            else:
                self.with_cursor = False
    
        self._set_cfunctions()
    
        # Install the error handler to prevent interpreter crashes: any error will raise a ScreenShotError exception
        self._handles.original_error_handler = self.xlib.XSetErrorHandler(_error_handler)
    
        self._handles.display = self.xlib.XOpenDisplay(display)
        if not self._handles.display:
            msg = f"Unable to open display: {display!r}."
>           raise ScreenShotError(msg)
E           mss.exception.ScreenShotError: Unable to open display: b':0'.

__class__  = <class 'mss.linux.MSS'>
display    = b':0'
kwargs     = {'display': ':0'}
msg        = "Unable to open display: b':0'."
self       = <mss.linux.MSS object at 0x7ffff5ba0880>

src/mss/linux.py:319: ScreenShotError
_______________________________ test_with_cursor _______________________________

display = ':0'

    def test_with_cursor(display: str) -> None:
        with mss.mss(display=display) as sct:
            assert not hasattr(sct, "xfixes")
            assert not sct.with_cursor
            screenshot_without_cursor = sct.grab(sct.monitors[1])
    
        # 1 color: black
        assert set(screenshot_without_cursor.rgb) == {0}
    
>       with mss.mss(display=display, with_cursor=True) as sct:

display    = ':0'
screenshot_without_cursor = <ScreenShot pos=0,0 size=200x200>
sct        = <mss.linux.MSS object at 0x7ffff5d864a0>

src/tests/test_gnu_linux.py:162: 
_ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ 
src/mss/factory.py:32: in mss
    return linux.MSS(**kwargs)
        kwargs     = {'display': ':0', 'with_cursor': True}
        linux      = <module 'mss.linux' from '/build/mss-10.0.0/src/mss/linux.py'>
        os_        = 'linux'
_ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ 

self = <mss.linux.MSS object at 0x7ffff49f3760>
kwargs = {'display': ':0', 'with_cursor': True}, display = b':0'
msg = "Unable to open display: b':0'."

    def __init__(self, /, **kwargs: Any) -> None:
        """GNU/Linux initialisations."""
        super().__init__(**kwargs)
    
        # Available thread-specific variables
        self._handles = local()
        self._handles.display = None
        self._handles.drawable = None
        self._handles.original_error_handler = None
        self._handles.root = None
    
        display = kwargs.get("display", b"")
        if not display:
            try:
                display = os.environ["DISPLAY"].encode("utf-8")
            except KeyError:
                msg = "$DISPLAY not set."
                raise ScreenShotError(msg) from None
    
        if not isinstance(display, bytes):
            display = display.encode("utf-8")
    
        if b":" not in display:
            msg = f"Bad display value: {display!r}."
            raise ScreenShotError(msg)
    
        if not _X11:
            msg = "No X11 library found."
            raise ScreenShotError(msg)
        self.xlib = cdll.LoadLibrary(_X11)
    
        if not _XRANDR:
            msg = "No Xrandr extension found."
            raise ScreenShotError(msg)
        self.xrandr = cdll.LoadLibrary(_XRANDR)
    
        if self.with_cursor:
            if _XFIXES:
                self.xfixes = cdll.LoadLibrary(_XFIXES)
            else:
                self.with_cursor = False
    
        self._set_cfunctions()
    
        # Install the error handler to prevent interpreter crashes: any error will raise a ScreenShotError exception
        self._handles.original_error_handler = self.xlib.XSetErrorHandler(_error_handler)
    
        self._handles.display = self.xlib.XOpenDisplay(display)
        if not self._handles.display:
            msg = f"Unable to open display: {display!r}."
>           raise ScreenShotError(msg)
E           mss.exception.ScreenShotError: Unable to open display: b':0'.

__class__  = <class 'mss.linux.MSS'>
display    = b':0'
kwargs     = {'display': ':0', 'with_cursor': True}
msg        = "Unable to open display: b':0'."
self       = <mss.linux.MSS object at 0x7ffff49f3760>

src/mss/linux.py:319: ScreenShotError
=========================== short test summary info ============================
FAILED src/tests/test_find_monitors.py::test_get_monitors - mss.exception.ScreenShotError: Unable to open display: b':99'.
FAILED src/tests/test_find_monitors.py::test_dimensions - mss.exception.ScreenShotError: Unable to open display: b':99'.
FAILED src/tests/test_gnu_linux.py::test_missing_fast_function_for_monitor_details_retrieval - mss.exception.ScreenShotError: Unable to open display: b':0'.
FAILED src/tests/test_gnu_linux.py::test_with_cursor - mss.exception.ScreenShotError: Unable to open display: b':0'.
============ 4 failed, 55 passed, 10 skipped, 7 deselected in 6.73s ============

```
## Additional context

This also makes python3.11-nodriver fail, which im a Maintainer for

## Metadata

 - system: `"x86_64-linux"`
 - host os: `Linux 6.6.66, NixOS, 25.05 (Warbler), 25.05.20241219.d70bd19`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.24.11`
 - nixpkgs: `/nix/store/8fwsiv0hd7nw1brkvka0jf1frk3m7qkr-source`

## Notify maintainers

@austinbutler

---

Note for maintainers: Please tag this issue in your PR.

---

Add a :+1: [reaction] to [issues you find important].

[reaction]: https://github.blog/2016-03-10-add-reactions-to-pull-requests-issues-and-comments/
[issues you find important]: https://github.com/NixOS/nixpkgs/issues?q=is%3Aissue+is%3Aopen+sort%3Areactions-%2B1-desc

---
GitHub: https://github.com/NixOS/nixpkgs/issues/371443
