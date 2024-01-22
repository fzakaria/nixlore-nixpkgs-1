From: "jcollie" <jcollie@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] python311Packages.maison: 1.4.2 -> 1.4.3
Date: Mon, 22 Jan 2024 16:51:43 +0000
Message-ID: <281188.c1904409276@nixpkgs.nixlore.dev>
In-Reply-To: <281188@nixpkgs.nixlore.dev>
References: <281188@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/281188#issuecomment-1904409276
X-GitHub-Login: jcollie
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This seems to have broken `yamlfix` now.
```
error: builder for '/nix/store/0aplk046a15280sdaqlq03561ydb755c-python3.11-yamlfix-1.16.0.drv' failed with exit code 1;
       last 10 log lines:
       > E                 File "/nix/store/asiphbpiy2gmidfm3xbwcikayhs66289-python3-3.11.7/lib/python3.11/re/_parser.py", line 170, in __getitem__
       > E                   return SubPattern(self.state, self.data[index])
       > E                          ^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^
       > E               ResourceWarning: unclosed file <_io.FileIO name='/build/pytest-of-nixbld/pytest-0/popen-gw0/test_check_one_file_changes0/source.yaml' mode='rb+' closefd=True>
       >
       > /nix/store/xbsrnrzlv658h5r85pkw6v17ns63wlnx-python3.11-pytest-7.4.3/lib/python3.11/site-packages/_pytest/unraisableexception.py:78: PytestUnraisableExceptionWarning
       > =========================== short test summary info ============================
       > FAILED tests/unit/test_services.py::TestFixCode::test_fix_code_respects_parent_lists_with_comments - pytest.PytestUnraisableExceptionWarning: Exception ignored in: <_io.FileIO ...
       > ======================== 1 failed, 106 passed in 2.81s =========================
       > /nix/store/v5irq7wvkr7kih0hhnch5nnv2dcq8c4f-stdenv-linux/setup: line 1557: pop_var_context: head of shell_variables not a function context
       For full logs, run 'nix log /nix/store/0aplk046a15280sdaqlq03561ydb755c-python3.11-yamlfix-1.16.0.drv'.
```
