From: "cnemo-cenic" <cnemo-cenic@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: python311Packages.weasyprint: Fatal Python error: Segmentation fault on aarch64-darwin
Date: Tue, 16 Jun 2026 18:41:29 +0000
Message-ID: <406614.c4722142174@nixpkgs.nixlore.dev>
In-Reply-To: <406614@nixpkgs.nixlore.dev>
References: <406614@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/406614#issuecomment-4722142174
X-GitHub-Login: cnemo-cenic
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

So I have narrowed down my failing tests to `test_unicode_range` and `test_ph_embedded`. The former is shown below, while the latter is inconsistent and generates the segfault I shared above.
```=================================== FAILURES ===================================
______________________________ test_unicode_range ______________________________

assert_pixels = <function assert_pixels.<locals>.<lambda> at 0x112dadd00>

    def test_unicode_range(assert_pixels):
>       assert_pixels('''
            __________
            _RRRRRR___
            _RRRRRRzz_
            __________
        ''', '''
          <style>
            @font-face {
              font-family: uni;
              src: url(weasyprint.otf);
              unicode-range: u+41, u+043-045, u+005?;
            }
            @page {
              size: 10px 4px;
            }
            body {
              color: red;
              font-family: uni;
              font-size: 2px;
              line-height: 0;
              margin: 2px 1px;
            }
          </style>ADZB''')

tests/draw/test_text.py:1296:
_ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _
tests/conftest.py:96: in <lambda>
    return lambda *args, **kwargs: draw.assert_pixels(
tests/draw/__init__.py:61: in assert_pixels
    assert_pixels_equal(name, width, height, pixels, expected_pixels)
_ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _

name = 'unicode_range', width = 10, height = 4
raw = ((255, 255, 255), (255, 255, 255), (255, 255, 255), (255, 255, 255), (255, 255, 255), (255, 255, 255), ...)
expected_raw = [(255, 255, 255), (255, 255, 255), (255, 255, 255), (255, 255, 255), (255, 255, 255), (255, 255, 255), ...]
tolerance = 0

    def assert_pixels_equal(name, width, height, raw, expected_raw, tolerance=0):
        """Take 2 matrices of pixels and assert that they are the same."""
        if raw != expected_raw:  # pragma: no cover
            pixels = zip_longest(raw, expected_raw, fillvalue=(-1, -1, -1))
            for i, (value, expected) in enumerate(pixels):
                if expected is None:
                    continue
                if any(abs(value - expected) > tolerance
                       for value, expected in zip(value, expected)):
                    actual_height = len(raw) // width
                    write_png(name, raw, width, actual_height)
                    expected_raw = [
                        pixel or (255, 255, 255) for pixel in expected_raw]
                    write_png(f'{name}.expected', expected_raw, width, height)
                    x = i % width
                    y = i // width
>                   pytest.fail(
                        f'Pixel ({x}, {y}) in {name}: '
                        f'expected rgba{expected}, got rgba{value}')
E                   Failed: Pixel (7, 1) in unicode_range: expected rgba(255, 255, 255), got rgba(255, 0, 0)
```
