From: "adfaure" <adfaure@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] python3Packages.tree-sitter-grammars: init at 0.22.5
Date: Sat, 07 Dec 2024 19:58:34 +0000
Message-ID: <320783.rc1874556129@nixpkgs.nixlore.dev>
In-Reply-To: <320783.rc1874119897@nixpkgs.nixlore.dev>
References: <320783@nixpkgs.nixlore.dev> <320783.rc1874119897@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/320783#discussion_r1874556129
X-GitHub-Login: adfaure
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/tree-sitter-grammars/default.nix b/pkgs/development/python-modules/tree-sitter-grammars/default.nix
> @@ -0,0 +1,162 @@
> [...]
> +          assert tree is not None
> +      '')
> +    ];
> +  };
> +
> +  preCheck = ''
> +    # https://github.com/NixOS/nixpkgs/issues/255262
> +    rm -r ${snakeCaseName}

### Summary of the issue
The `pytest -m` command used by the `pytestCheckHook` (`pkgs/development/interpreters/python/hooks/pytest-check-hook.sh`) adds the current directory to `sys.path` (documented [here](https://docs.pytest.org/en/7.1.x/explanation/pythonpath.html#invoking-pytest-versus-python-m-pytest)).

With this setup, the current directory is prioritized before the Python site-packages folder in `sys.path`. Both locations contain a directory named `${snakeCaseName}`. When Python tries to load the module, it prioritizes the current directory, which lacks the compiled binding, causing the test to fail. *The compiled binding resides in `$out/${python.sitePackages}` after the build.*

This issue primarily affects bindings since the source does not include the compiled object.

---

### Example: `tree-sitter-python` grammar (`snakeCaseName` = `tree_sitter_python`)

During testing, the `sys.path` includes the following critical paths (among others). The second and third paths both contain a `tree_sitter_python` directory, but the first path is where the tests reside:
```plaintext
'/build/python-tree-sitter-python-source/tests'
'/build/python-tree-sitter-python-source'
'/nix/store/qs13k1z45jxh1q3hsda470f9r3i0pc86-python3.12-python-tree-sitter-python-0.24.3/lib/python3.12/site-packages'
...
```

---

#### Directory contents:

1. **First directory: `/build/python-tree-sitter-python-source`**
   ```
   .
   ├── build
   │   ├── lib.linux-x86_64-cpython-312
   │   │   └── tree_sitter_python
   │   │       ├── __init__.py
   │   │       ├── _binding.abi3.so
   │   │       └── binding.c
   ...
   ├── tests
   │   └── test_language.py
   ├── tree_sitter_python
   │   ├── __init__.py
   │   └── binding.c
   └── tree_sitter_python.egg-info
   ```

2. **Second directory: `$out/${python.sitePackages}` (`/nix/store/qs13k1z45jxh1q3hsda470f9r3i0pc86-python3.12-python-tree-sitter-python-0.24.3/lib/python3.12/site-packages`)**
   ```
   ├── tree_sitter_python
   │   ├── __init__.py
   │   ├── _binding.abi3.so
   │   ├── binding.c
   │   └── __pycache__
   └── tree_sitter_python-0.24.3.dist-info
   ```

---

#### Failure mechanism:

When the test imports `tree_sitter_python`, Python looks in the first matching directory in `sys.path`. In this case, it prioritizes `/build/python-tree-sitter-python-source`, which does not contain the compiled `_binding.abi3.so` object. This results in an import error:
```
ImportError: No module named 'tree_sitter_python._binding'
```

---

I hope this raises the confusions.
