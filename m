From: "nh2" <nh2@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] doctr: init at 0.7.0. Also dependencies mplcursors and pypdfium2
Date: Sun, 12 Nov 2023 13:20:03 +0000
Message-ID: <265735.rc1390409773@nixpkgs.nixlore.dev>
In-Reply-To: <265735.rc1390301659@nixpkgs.nixlore.dev>
References: <265735@nixpkgs.nixlore.dev> <265735.rc1390301659@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/265735#discussion_r1390409773
X-GitHub-Login: nh2
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/pypdfium2/bin.nix b/pkgs/development/python-modules/pypdfium2/bin.nix
> @@ -0,0 +1,152 @@
> [...]
> +  # https://github.com/pypdfium2-team/pypdfium2/tree/30c60af438b7cd90e22d42dd2ba5bffdeb568c42#install-source-caller
> +  # with the addition of `--compile-libdirs`, which fixes `ctypesgen` warning:
> +  #     WARNING: Could not load library 'pdfium'. Okay, I'll try to load it at runtime instead.
> +  preConfigure = ''
> +    "${ctypesgen_pypdfium_fork}/bin/ctypesgen" \
> +      --library pdfium \
> +      --compile-libdirs "${pdfium-bin}/lib" \
> +      --runtime-libdirs "${pdfium-bin}/lib" \

@mara004 It seems to work with both `--runtime-libdirs "${pdfium-bin}/lib"` and `--runtime-libdirs .`.

With `--runtime-libdirs "${pdfium-bin}/lib"`, the generated `lib/python3.11/site-packages/pypdfium2_raw/bindings.py` contains:
```python
_libdirs = ['/nix/store/q79y5h4af3vyi5kqbrwgjm6zxasshp7k-pdfium-bin/lib']
_allow_system_search = True
_libpath = _find_library("pdfium", _libdirs, _allow_system_search)
_lib = ctypes.CDLL(_libpath)
```
With `--runtime-libdirs .` the first line is
```
_libdirs = ['.']
```
instead.

> supposing `${pdfium-bin}` is not available at runtime?

The above `_libdirs = ['/nix/store/q79y5h4af3vyi5kqbrwgjm6zxasshp7k-pdfium-bin/lib']` makes `${pdfium-bin}` available at runtime.

> Or if it is, you wouldn't have to copy in the binary below.

Right -- my understanding was that `--runtime-libdirs .` with the `cp` is for bundling the `.so` inside `pypdfium2`, while `--compile-libdirs "${pdfium-bin}/lib"` would be to reference it.

Nixpkgs would likely rather reference it (better build deduplication / sharing of dependencies), but I found that removing the `cp` has the inconvenient side effect that it produces this error:
```
Version uncertain: git repo not available.
Falling back to autorelease record.
Traceback (most recent call last):
  File "/build/source/nix_run_setup", line 8, in <module>
    exec(compile(getattr(tokenize, 'open', open)(__file__).read().replace('\\r\\n', '\\n'), __file__, 'exec'))
  File "setup.py", line 154, in <module>
    main()
  File "setup.py", line 150, in main
    run_setup(modnames, pl_name, pdfium_ver)
  File "setup.py", line 134, in run_setup
    assert_exists(ModuleDir_Raw, kwargs["package_data"]["pypdfium2_raw"])
  File "setup.py", line 76, in assert_exists
    assert False, f"Missing data files: {missing}"
AssertionError: Missing data files: ['libpdfium.so']
```
This is because of:
```python
    elif pl_name == ExtPlats.system:
        kwargs["package_data"]["pypdfium2_raw"] = [VersionFN, BindingsFN]
    else:
        # ...
        kwargs["package_data"]["pypdfium2_raw"] = [VersionFN, BindingsFN, libname]
```
I'm currently setting `PDFIUM_PLATFORM='prepared!linux_x64:6110`, not `PDFIUM_PLATFORM='prepared!system:6110`, so the lower branch is taken and it expects the `libname` (`.so`) in the `pypdfium2_raw` directory.

So far from the `pypdfium2` README I understood `system` to denotate "when the system has _built_ the `.so`", and `linux_x64` to be used when using the `pdfium` binary releases, but maybe "placing the binary relase `.so` in a system directory" also means I should better use `system` instead?
