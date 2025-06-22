From: "yzx9" <yzx9@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python3Packages.litellm: 1.72.2 -> 1.72.6
Date: Sun, 22 Jun 2025 02:05:18 +0000
Message-ID: <418686.c2993875406@nixpkgs.nixlore.dev>
In-Reply-To: <418686@nixpkgs.nixlore.dev>
References: <418686@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/418686#issuecomment-2993875406
X-GitHub-Login: yzx9
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

newelle was broken by `lxml-html-clean`

for aider, see: https://github.com/NixOS/nixpkgs/pull/417790#issuecomment-2990653071

`lxml-ttml-clean` error log
Hydra: https://hydra.nixos.org/job/nixpkgs/trunk/python312Packages.lxml-html-clean.aarch64-darwin
```console
Running phase: pythonImportsCheckPhase
@nix {"action":"setPhase","phase":"pythonImportsCheckPhase"}
Executing pythonImportsCheckPhase
Check whether the following modules can be imported: lxml_html_clean
Running phase: unittestCheckPhase
@nix {"action":"setPhase","phase":"unittestCheckPhase"}
Executing unittestCheckPhase
unittest flags: ''
.......F.FF...s.............
======================================================================
FAIL: test_host_whitelist_invalid (tests.test_clean.CleanerTest.test_host_whitelist_invalid)
----------------------------------------------------------------------
Traceback (most recent call last):
  File "/build/source/tests/test_clean.py", line 343, in test_host_whitelist_invalid
    self.assertEqual(expected, cleaner.clean_html(html))
    ~~~~~~~~~~~~~~~~^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^
AssertionError: '<div></div>' != '<div>&lt;/div&gt;</div>'
- <div></div>
+ <div>&lt;/div&gt;</div>


======================================================================
FAIL: test_host_whitelist_sneaky_userinfo (tests.test_clean.CleanerTest.test_host_whitelist_sneaky_userinfo)
----------------------------------------------------------------------
Traceback (most recent call last):
  File "/build/source/tests/test_clean.py", line 350, in test_host_whitelist_sneaky_userinfo
    self.assertEqual(expected, cleaner.clean_html(html))
    ~~~~~~~~~~~~~~~~^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^
AssertionError: '<div></div>' != '<div>&lt;/div&gt;</div>'
- <div></div>
+ <div>&lt;/div&gt;</div>


======================================================================
FAIL: test_host_whitelist_valid (tests.test_clean.CleanerTest.test_host_whitelist_valid)
----------------------------------------------------------------------
Traceback (most recent call last):
  File "/build/source/tests/test_clean.py", line 337, in test_host_whitelist_valid
    self.assertEqual(expected, cleaner.clean_html(html))
    ~~~~~~~~~~~~~~~~^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^
AssertionError: '<div><iframe src="https://example.com/page"></iframe></div>' != '<div><iframe src="https://example.com/page">&lt;/div&gt;</iframe></div>'
- <div><iframe src="https://example.com/page"></iframe></div>
+ <div><iframe src="https://example.com/page">&lt;/div&gt;</iframe></div>
?                                             ++++++++++++


----------------------------------------------------------------------
Ran 28 tests in 0.004s

FAILED (failures=3, skipped=1)
```
</details?
