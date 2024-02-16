From: "trofi" <trofi@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] sng: 1.1.0 -> 1.1.1
Date: Fri, 16 Feb 2024 10:08:34 +0000
Message-ID: <289247.c1948091725@nixpkgs.nixlore.dev>
In-Reply-To: <289247@nixpkgs.nixlore.dev>
References: <289247@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/289247#issuecomment-1948091725
X-GitHub-Login: trofi
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Breaks a bunch of `diffoscope` `png` tests:

```
diffoscope> __________________________________ test_diff ___________________________________
diffoscope> differences = []
diffoscope>     @skip_unless_tools_exist("sng")
diffoscope>     def test_diff(differences):
diffoscope>         expected_diff = get_data("png_expected_diff")
diffoscope> >       assert differences[0].unified_diff == expected_diff
diffoscope> E       IndexError: list index out of range
diffoscope> tests/comparators/test_png.py:51: IndexError
diffoscope> =============================== warnings summary ===============================
diffoscope> ../../nix/store/bcmndjfhnxqacm5w9fp1hq467v1w143c-python3.11-PyPDF2-3.0.1/lib/python3.11/site-packages/PyPDF2/__init__.py:21
diffoscope>   /nix/store/bcmndjfhnxqacm5w9fp1hq467v1w143c-python3.11-PyPDF2-3.0.1/lib/python3.11/site-packages/PyPDF2/__init__.py:21: DeprecationWarning: PyPDF2 is deprecated. Please move to the pypdf library instead.
diffoscope>     warnings.warn(
diffoscope> -- Docs: https://docs.pytest.org/en/stable/how-to/capture-warnings.html
diffoscope> =========================== short test summary info ============================
diffoscope> FAILED tests/comparators/test_png.py::test_diff - IndexError: list index out of range
diffoscope> ===== 1 failed, 595 passed, 116 skipped, 5 deselected, 1 warning in 15.65s =====
```
