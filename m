From: "philiptaron" <philiptaron@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] diffoscope: 261 -> 263
Date: Fri, 05 Apr 2024 01:58:09 +0000
Message-ID: <300021.r1981504224@nixpkgs.nixlore.dev>
In-Reply-To: <300021@nixpkgs.nixlore.dev>
References: <300021@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/300021#pullrequestreview-1981504224
X-GitHub-Login: philiptaron
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I clicked too fast.

I get a build failure:
```
=================================== FAILURES ===================================
__________________________________ test_diff ___________________________________

differences = []

    @skip_unless_tool_is_at_least("ssh-keygen", openssh_version, "6.9")
    def test_diff(differences):
        expected_diff = get_data("openssh_pub_key_expected_diff")
>       assert differences[0].unified_diff == expected_diff
E       IndexError: list index out of range

tests/comparators/test_openssh_pub_key.py:60: IndexError
__________________________ test_compare_non_existing ___________________________

monkeypatch = <_pytest.monkeypatch.MonkeyPatch object at 0x7ffee6065010>
opensshpubkey1 = <<class 'abc.PublicKeyFile'> /build/diffoscope-262/tests/data/test_openssh_pub_key1.pub>

    @skip_unless_tools_exist("ssh-keygen")
    def test_compare_non_existing(monkeypatch, opensshpubkey1):
        monkeypatch.setattr(Config(), "new_file", True)
        difference = opensshpubkey1.compare(
            MissingFile("/nonexisting", opensshpubkey1)
        )
        assert difference.source2 == "/nonexisting"
>       assert len(difference.details) > 0
E       assert 0 > 0
E        +  where 0 = len([])
E        +    where [] = <Difference /build/diffoscope-262/tests/data/test_openssh_pub_key1.pub -- /nonexisting []>.details

tests/comparators/test_openssh_pub_key.py:70: AssertionError
=============================== warnings summary ===============================
../../nix/store/4vdc8i6i2yrs7nvqfa4fcypksaqabrcr-python3.11-pypdf2-3.0.1/lib/python3.11/site-packages/PyPDF2/__init__.py:21
  /nix/store/4vdc8i6i2yrs7nvqfa4fcypksaqabrcr-python3.11-pypdf2-3.0.1/lib/python3.11/site-packages/PyPDF2/__init__.py:21: DeprecationWarning: PyPDF2 is deprecated. Please move to the pypdf library instead.
    warnings.warn(

-- Docs: https://docs.pytest.org/en/stable/how-to/capture-warnings.html
=========================== short test summary info ============================
FAILED tests/comparators/test_openssh_pub_key.py::test_diff - IndexError: list index out of range
FAILED tests/comparators/test_openssh_pub_key.py::test_compare_non_existing - assert 0 > 0
= 2 failed, 671 passed, 37 skipped, 5 deselected, 1 xfailed, 1 xpassed, 1 warning in 33.67s =
```
