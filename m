From: "gaelj" <gaelj@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python3Packages.textual-image: init at 0.8.2
Date: Thu, 27 Mar 2025 08:21:58 +0000
Message-ID: <393357.rc2015920960@nixpkgs.nixlore.dev>
In-Reply-To: <393357.rc2015018916@nixpkgs.nixlore.dev>
References: <393357@nixpkgs.nixlore.dev> <393357.rc2015018916@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/393357#discussion_r2015920960
X-GitHub-Login: gaelj
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/textual-image/default.nix b/pkgs/development/python-modules/textual-image/default.nix
> @@ -0,0 +1,43 @@
> [...]
> +
> +  dependencies = [
> +    pillow
> +    rich
> +  ];
> +
> +  pythonImportsCheck = [ "textual_image" ];
> +

When I do this, the tests fail with `ModuleNotFoundError: No module named 'syrupy'`

It seems like `syrupy` isn't packaged in nixpkgs.

Should I add `doCheck = false;` with a comment about syrupi to clarify this ?

---
```
error: builder for '/nix/store/2nyzl8fj9wrdqhjgdfkz53nkix8i8j83-python3.12-textual-image-0.7.0.drv' failed with exit code 2;
       last 25 log lines:
       > /nix/store/f2krmq3iv5nibcvn4rw7nrnrciqprdkh-python3-3.12.9/lib/python3.12/importlib/__init__.py:90: in import_module
       >     return _bootstrap._gcd_import(name[level:], package, level)
       > tests/test_sixel.py:2: in <module>
       >     from syrupy.assertion import SnapshotAssertion
       > E   ModuleNotFoundError: No module named 'syrupy'
       > =============================== warnings summary ===============================
       > ../../nix/store/aldsnf9wag98sdh21girchlcxw4nj4ip-python3.12-pytest-8.3.5/lib/python3.12/site-packages/_pytest/config/__init__.py:1441
       >   /nix/store/aldsnf9wag98sdh21girchlcxw4nj4ip-python3.12-pytest-8.3.5/lib/python3.12/site-packages/_pytest/config/__init__.py:1441: PytestConfigWarning: Unknown config option: asyncio_default_fixture_loop_scope
       >
       >     self._warn_or_fail_if_strict(f"Unknown config option: {key}\n")
       >
       > ../../nix/store/aldsnf9wag98sdh21girchlcxw4nj4ip-python3.12-pytest-8.3.5/lib/python3.12/site-packages/_pytest/config/__init__.py:1441
       >   /nix/store/aldsnf9wag98sdh21girchlcxw4nj4ip-python3.12-pytest-8.3.5/lib/python3.12/site-packages/_pytest/config/__init__.py:1441: PytestConfigWarning: Unknown config option: asyncio_mode
       >
       >     self._warn_or_fail_if_strict(f"Unknown config option: {key}\n")
       >
       > -- Docs: https://docs.pytest.org/en/stable/how-to/capture-warnings.html
       > =========================== short test summary info ============================
       > ERROR tests/renderable/test_halfcell.py
       > ERROR tests/renderable/test_sixel.py
       > ERROR tests/renderable/test_tgp.py
       > ERROR tests/renderable/test_unicode.py
       > ERROR tests/test_sixel.py
       > !!!!!!!!!!!!!!!!!!! Interrupted: 5 errors during collection !!!!!!!!!!!!!!!!!!!!
       > ======================== 2 warnings, 5 errors in 0.19s =========================
       For full logs, run 'nix log /nix/store/2nyzl8fj9wrdqhjgdfkz53nkix8i8j83-python3.12-textual-image-0.7.0.drv'.

```
