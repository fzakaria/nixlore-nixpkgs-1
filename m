From: "pcboy" <pcboy@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] python312Packages.textual: 0.86.1 -> 1.0.0
Date: Thu, 02 Jan 2025 08:32:16 +0000
Message-ID: <370103.rc1900640943@nixpkgs.nixlore.dev>
In-Reply-To: <370103.rc1900597002@nixpkgs.nixlore.dev>
References: <370103@nixpkgs.nixlore.dev> <370103.rc1900597002@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/370103#discussion_r1900640943
X-GitHub-Login: pcboy
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/textual/default.nix b/pkgs/development/python-modules/textual/default.nix
> @@ -68,10 +69,16 @@ buildPythonPackage rec {
>    disabledTests = [
>      # Assertion issues
>      "test_textual_env_var"
> +    "test_cursor_page_down"
> +    "test_cursor_page_up"

Yep, here is what I get with `nixpkgs-review pr 370103` and I'm on `x86_64-linux` (NixOS):
```
error: builder for '/nix/store/vz5h9iwkylcanzx1n2ad7w6hp0s7d5aa-python3.13-textual-1.0.0.drv' failed with exit code 1;
       last 25 log lines:
       > E               start: (78, 1) != (79, 1)
       > E               At index 0 diff: 78 != 79...
       > E             
       > E             ...Full output truncated (7 lines hidden), use '-vv' to show
       >
       > tests/text_area/test_selection_bindings.py:270: AssertionError
       > =============================== warnings summary ===============================
       > ../../nix/store/hhi8xss4svmiiydklnijdqpv3jjg4l30-python3.13-pytest-8.3.3/lib/python3.13/site-packages/_pytest/config/__init__.py:1441: 13 warnings
       >   /nix/store/hhi8xss4svmiiydklnijdqpv3jjg4l30-python3.13-pytest-8.3.3/lib/python3.13/site-packages/_pytest/config/__init__.py:1441: PytestConfigWarning: Unknown config option: asyncio_default_fixture_loop_scope
       >
       >     self._warn_or_fail_if_strict(f"Unknown config option: {key}\n")
       >
       > tests/test_screens.py::test_auto_focus_on_screen_if_app_auto_focus_is_disabled
       >   /nix/store/iw00qzivdjj77v3r22lazg3nhp269zlr-python3.13-textual-1.0.0/lib/python3.13/site-packages/textual/cache.py:226: RuntimeWarning: coroutine 'test_async_reactive_watch_callbacks_go_on_the_watcher.<locals>.MyApp.callback' was never awaited
       >     def __init__(self, maxsize: int) -> None:
       >   Enable tracemalloc to get traceback where the object was allocated.
       >   See https://docs.pytest.org/en/stable/how-to/capture-warnings.html#resource-warnings for more info.
       >
       > -- Docs: https://docs.pytest.org/en/stable/how-to/capture-warnings.html
       > =========================== short test summary info ============================
       > FAILED tests/text_area/test_selection_bindings.py::test_cursor_page_down[False] - AssertionError: assert Selection(sta..., end=(22, 1)) == Selection(sta..., ...
       > FAILED tests/text_area/test_selection_bindings.py::test_cursor_page_down[True] - AssertionError: assert Selection(sta..., end=(22, 1)) == Selection(sta..., ...
       > FAILED tests/text_area/test_selection_bindings.py::test_cursor_page_up[False] - AssertionError: assert Selection(sta..., end=(78, 1)) == Selection(sta..., ...
       > FAILED tests/text_area/test_selection_bindings.py::test_cursor_page_up[True] - AssertionError: assert Selection(sta..., end=(78, 1)) == Selection(sta..., ...
       > ====== 4 failed, 2740 passed, 1 skipped, 4 xfailed, 14 warnings in 26.93s ======
       For full logs, run 'nix log /nix/store/vz5h9iwkylcanzx1n2ad7w6hp0s7d5aa-python3.13-textual-1.0.0.drv'.
```
