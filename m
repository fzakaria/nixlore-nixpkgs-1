From: "yzx9" <yzx9@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] python3Packages.plotly: 6.1.0 -> 6.1.2, unbreak on darwin
Date: Fri, 20 Jun 2025 04:20:03 +0000
Message-ID: <418321.c2989749723@nixpkgs.nixlore.dev>
In-Reply-To: <418321@nixpkgs.nixlore.dev>
References: <418321@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/418321#issuecomment-2989749723
X-GitHub-Login: yzx9
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Many unit tests were failing during NumPy import with the following error: RecursionError: maximum recursion depth exceeded. We had previously removed some tests for the same reason, but that patch was dropped in the recent update (#408185). However, the newly added tests are now causing failures on Darwin. Let’s disable them for now.

details
```console
ERROR tests/test_plotly_utils/validators/test_pandas_series_input.py::test_color_validator_categorical[Index] - RecursionError: maximum recursion depth exceeded
= 175 failed, 2855 passed, 21 skipped, 192 deselected, 4 xfailed, 686 warnings, 2 errors in 74.32s (0:01:14) =
```
error:
```console
tests/test_plotly_utils/validators/test_xarray_input.py:126: 
_ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ 
_plotly_utils/basevalidators.py:1395: in validate_coerce
    self.raise_invalid_val(v)
_plotly_utils/basevalidators.py:308: in raise_invalid_val
    v=repr(v),
/nix/store/qzqlix3rhk63zsmf05p1w14cx78rh96c-python3.12-xarray-2025.04.0/lib/python3.12/site-packages/xarray/core/common.py:184: in>
    return formatting.array_repr(self)
/nix/store/q54d9qqlb27g2nf9ja4zsa89gl7b3yvm-python3-3.12.11/lib/python3.12/reprlib.py:21: in wrapper
    result = user_function(self)
/nix/store/qzqlix3rhk63zsmf05p1w14cx78rh96c-python3.12-xarray-2025.04.0/lib/python3.12/site-packages/xarray/core/formatting.py:688>
    data_repr = short_data_repr(arr)
/nix/store/qzqlix3rhk63zsmf05p1w14cx78rh96c-python3.12-xarray-2025.04.0/lib/python3.12/site-packages/xarray/core/formatting.py:657>
    return limit_lines(repr(array.data), limit=40)
/nix/store/4xvvphpbvk5kkiqqnq3hflipbzb7ym2q-python3.12-numpy-2.3.0/lib/python3.12/site-packages/numpy/_core/arrayprint.py:1621: in>
    extras.append(f"dtype={dtype_short_repr(arr.dtype)}")
/nix/store/4xvvphpbvk5kkiqqnq3hflipbzb7ym2q-python3.12-numpy-2.3.0/lib/python3.12/site-packages/numpy/_core/arrayprint.py:1574: in>
    return f"'{str(dtype)}'"
/nix/store/4xvvphpbvk5kkiqqnq3hflipbzb7ym2q-python3.12-numpy-2.3.0/lib/python3.12/site-packages/numpy/__init__.py:852: in <module>
    from . import exceptions
<frozen importlib._bootstrap>:1412: in _handle_fromlist
    ???
/nix/store/4xvvphpbvk5kkiqqnq3hflipbzb7ym2q-python3.12-numpy-2.3.0/lib/python3.12/site-packages/numpy/__init__.py:733: in __getatt>
    import numpy.exceptions as exceptions
/nix/store/4xvvphpbvk5kkiqqnq3hflipbzb7ym2q-python3.12-numpy-2.3.0/lib/python3.12/site-packages/numpy/__init__.py:733: in __getatt>
    import numpy.exceptions as exceptions
E   RecursionError: maximum recursion depth exceeded
!!! Recursion detected (same locals & position)
```
caused by the following code:
```python
"""
Stand-alone module to provide information about whether optional deps exist.

"""

from importlib import import_module
import logging
import sys

logger = logging.getLogger(__name__)
_not_importable = set()


def get_module(name, should_load=True):
    """
    Return module or None. Absolute import is required.

    :param (str) name: Dot-separated module path. E.g., 'scipy.stats'.
    :raise: (ImportError) Only when exc_msg is defined.
    :return: (module|None) If import succeeds, the module will be returned.

    """
    if not should_load:
        return sys.modules.get(name, None)

    if name not in _not_importable:
        try:
            return import_module(name)
        except ImportError:
            _not_importable.add(name)
        except Exception:
            _not_importable.add(name)
            msg = f"Error importing optional module {name}"
            logger.exception(msg)

    return None
```
