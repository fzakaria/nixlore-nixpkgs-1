From: "ArtixBTW" <ArtixBTW@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] gdtoolkit_4: init at 4.2.2
Date: Thu, 06 Jun 2024 16:11:59 +0000
Message-ID: <291040.c2152908110@nixpkgs.nixlore.dev>
In-Reply-To: <291040@nixpkgs.nixlore.dev>
References: <291040@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/291040#issuecomment-2152908110
X-GitHub-Login: ArtixBTW
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Oh, I only tested by actually running it as part of my system (actually using it). Also tried nixpkgs-review now, and it fails some tests:
> 
> ```
> ❯ nix-shell -p nixpkgs-review --run "nixpkgs-review pr 291040"
> [...]
> error: builder for '/nix/store/9s9kzlm9vj39inkznyb64i5hhaamj94j-gdtoolkit-4.2.2.drv' failed with exit code 1;
>        last 10 log lines:
>        > gdtoolkit/parser/parser.py:8
>        >   /build/source/gdtoolkit/parser/parser.py:8: DeprecationWarning: pkg_resources is deprecated as an API. See https://setuptools.pypa.io/en/latest/pkg_resources.html
>        >     import pkg_resources
>        >
>        > -- Docs: https://docs.pytest.org/en/stable/how-to/capture-warnings.html
>        > =========================== short test summary info ============================
>        > FAILED tests/generated/test_expression_parsing.py::test_expression_parsing - hypothesis.errors.InvalidArgument: Undefined terminals ['_DEDENT', '_INDENT...
>        > FAILED tests/generated/test_expression_parsing.py::test_expression_formatting - hypothesis.errors.InvalidArgument: Undefined terminals ['_DEDENT', '_INDENT...
>        > ===== 2 failed, 496 passed, 307 skipped, 2 deselected, 1 warning in 11.69s =====
>        > /nix/store/xfhkjnpqjwlf6hlk1ysmq3aaq80f3bjj-stdenv-linux/setup: line 1579: pop_var_context: head of shell_variables not a function context
>        For full logs, run 'nix log /nix/store/9s9kzlm9vj39inkznyb64i5hhaamj94j-gdtoolkit-4.2.2.drv'.
> error: 1 dependencies of derivation '/nix/store/7jxp9pnzc5r05b8bizxxa6aqcnx56czv-review-shell.drv' failed to build
> 
> Link to currently reviewing PR:
> https://github.com/NixOS/nixpkgs/pull/291040
> 
> 2 packages failed to build:
> gdtoolkit_4 gdtoolkit_4.dist
> 
> 2 packages built:
> gdtoolkit_3 gdtoolkit_3.dist
> ```

I've been using this locally and worked around this by just disabling tests for these.
```diff
+  disabledTestPaths = [
+    "tests/generated/test_expression_parsing.py"
+    "tests/gdradon/test_executable.py"
+  ];
```
What I find odd though is that if I do multiple rebuilds these tests *sometimes* don't fail and sometimes do, quite odd, also not quite sure why `disabledTests` isn't disabling the individual tests that seem to be failing.
