From: "amadejkastelic" <amadejkastelic@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] harfbuzz: default withCoreText to true on darwin
Date: Tue, 13 May 2025 15:44:10 +0000
Message-ID: <406734.rc2087140970@nixpkgs.nixlore.dev>
In-Reply-To: <406734.rc2086891294@nixpkgs.nixlore.dev>
References: <406734@nixpkgs.nixlore.dev> <406734.rc2086891294@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/406734#discussion_r2087140970
X-GitHub-Login: amadejkastelic
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/weasyprint/default.nix b/pkgs/development/python-modules/weasyprint/default.nix
> @@ -93,10 +93,14 @@ buildPythonPackage rec {
> [...]
> -  '';
> +  preCheck =
> +    ''
> +      # Fontconfig wants to create a cache.
> +      export HOME=$TMPDIR
> +    ''
> +    + lib.optionalString stdenv.isDarwin ''
> +      export DYLD_LIBRARY_PATH="${harfbuzz.out}/lib:${pango.out}/lib:${glib.out}/lib:${fontconfig.lib}/lib:$DYLD_LIBRARY_PATH";

This should already be hardcoded by the existing patch.

Running with PYTHONFAULTHANDLER=1:
```bash
➜  nixpkgs git:(weasyprint) PYTHONFAULTHANDLER=1 ./result/bin/weasyprint https://example.com/ temp.pdf

WARNING: Ignored `box-shadow: 2px 3px 7px 2px rgba(0,0,0,0.02)` at 15:9, unknown property.
WARNING: Expected a media type, got '(max-width: 700px)'
WARNING: Invalid media type ' (max-width: 700px) ' the whole @media rule was ignored at 21:5.
Fatal Python error: Segmentation fault

Current thread 0x000000020849c840 (most recent call first):
  File "/nix/store/bl1f6dadds9gfqlpap9vcp676ms0fixl-python3.12-weasyprint-65.1/lib/python3.12/site-packages/weasyprint/pdf/fonts.py", line 221 in _harfbuzz_subset
  File "/nix/store/bl1f6dadds9gfqlpap9vcp676ms0fixl-python3.12-weasyprint-65.1/lib/python3.12/site-packages/weasyprint/pdf/fonts.py", line 188 in subset
  File "/nix/store/bl1f6dadds9gfqlpap9vcp676ms0fixl-python3.12-weasyprint-65.1/lib/python3.12/site-packages/weasyprint/pdf/fonts.py", line 117 in clean
  File "/nix/store/bl1f6dadds9gfqlpap9vcp676ms0fixl-python3.12-weasyprint-65.1/lib/python3.12/site-packages/weasyprint/pdf/fonts.py", line 299 in build_fonts_dictionary
  File "/nix/store/bl1f6dadds9gfqlpap9vcp676ms0fixl-python3.12-weasyprint-65.1/lib/python3.12/site-packages/weasyprint/pdf/__init__.py", line 283 in generate_pdf
  File "/nix/store/bl1f6dadds9gfqlpap9vcp676ms0fixl-python3.12-weasyprint-65.1/lib/python3.12/site-packages/weasyprint/document.py", line 391 in write_pdf
  File "/nix/store/bl1f6dadds9gfqlpap9vcp676ms0fixl-python3.12-weasyprint-65.1/lib/python3.12/site-packages/weasyprint/__init__.py", line 265 in write_pdf
  File "/nix/store/bl1f6dadds9gfqlpap9vcp676ms0fixl-python3.12-weasyprint-65.1/lib/python3.12/site-packages/weasyprint/__main__.py", line 194 in main
  File "/nix/store/bl1f6dadds9gfqlpap9vcp676ms0fixl-python3.12-weasyprint-65.1/bin/.weasyprint-wrapped", line 9 in <module>

Extension modules: _cffi_backend, _brotli, PIL._imaging (total: 3)
[1]    68449 segmentation fault  PYTHONFAULTHANDLER=1 ./result/bin/weasyprint https://example.com/ temp.pdf
```
The line where it segfaults is trying to subset fonts:
```python
def subset(self, cmap, hinting):
    """Remove unused glyphs and tables from font."""
    if not cmap:
        return

    if harfbuzz_subset and harfbuzz.hb_version_atleast(4, 1, 0):
        # 4.1.0 is required for hb_set_add_sorted_array.
        self._harfbuzz_subset(cmap, hinting)
    else:
        self._fonttools_subset(cmap, hinting)
```
If hearfbuzz_subset doesn't exist it falls back. It works if I set `harfbuzz_subset` to an invalid library path.

This is the harfbuzz-subset that is set in the code (looks correct to me):
```bash
➜  nixpkgs git:(weasyprint) otool -L /nix/store/dlwzmn50b1wi5890kzr4mqvgqkfciwkp-harfbuzz-10.2.0/lib/libharfbuzz-subset.dylib
/nix/store/dlwzmn50b1wi5890kzr4mqvgqkfciwkp-harfbuzz-10.2.0/lib/libharfbuzz-subset.dylib:
        /nix/store/dlwzmn50b1wi5890kzr4mqvgqkfciwkp-harfbuzz-10.2.0/lib/libharfbuzz-subset.0.dylib (compatibility version 61020.0.0, current version 61020.0.0)
        /nix/store/dlwzmn50b1wi5890kzr4mqvgqkfciwkp-harfbuzz-10.2.0/lib/libharfbuzz.0.dylib (compatibility version 61020.0.0, current version 61020.0.0)
        /usr/lib/libSystem.B.dylib (compatibility version 1.0.0, current version 1292.100.5)
```
Not sure what else to try, the only thing that comes to mind is to disable `harfbuzz_subset` for darwin.
