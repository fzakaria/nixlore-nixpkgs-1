From: "adfaure" <adfaure@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] python3Packages.tree-sitter-grammars: init at 0.22.5
Date: Tue, 03 Dec 2024 13:05:45 +0000
Message-ID: <320783.rc1867690892@nixpkgs.nixlore.dev>
In-Reply-To: <320783.rc1653148133@nixpkgs.nixlore.dev>
References: <320783@nixpkgs.nixlore.dev> <320783.rc1653148133@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/320783#discussion_r1867690892
X-GitHub-Login: adfaure
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/tree-sitter-grammars/default.nix b/pkgs/development/python-modules/tree-sitter-grammars/default.nix
> @@ -0,0 +1,128 @@
> [...]
> +  inherit (grammarDrv) version;
> +
> +  snakeCaseName = lib.replaceStrings [ "-" ] [ "_" ] name;
> +  drvPrefix = "python-${name}";
> +  langIdentOverrides = {
> +    tree_sitter_org_nvim = "tree_sitter_org";
> +  };
> +  langIdent = langIdentOverrides.${snakeCaseName} or snakeCaseName;

Hi, back at this issue.

The [commit](https://github.com/NixOS/nixpkgs/commit/1705882eb6d2c716e6ce500f32e92b0055d3a5c2#diff-380eb11bc1b25db921eca3698da3fc59c42bb7aff9d7b01ba8b04340c1f034aeR70) you pointed out is about avoiding name collisions if multiple grammars end up sharing the same name (`tree_sitter_org`) in nixpkgs.

The renaming in our package is related to how the shared objects are compiled, regardless of the grammar names in Nix. Specifically, the grammar is compiled with the name `tree_sitter_org`, and the binding relies on this symbol name when loading the grammar.

Without this renaming, the binding fails to work. The test results in the following error:
```
       > Traceback (most recent call last):
       >   File "<string>", line 1, in <module>
       >   File "<string>", line 1, in <lambda>
       >   File "/nix/store/px2nj16i5gc3d4mnw5l1nclfdxhry61p-python3-3.12.7/lib/python3.12/importlib/__init__.py", line 90, in import_module
       >     return _bootstrap._gcd_import(name[level:], package, level)
       >            ^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^
       >   File "<frozen importlib._bootstrap>", line 1387, in _gcd_import
       >   File "<frozen importlib._bootstrap>", line 1360, in _find_and_load
       >   File "<frozen importlib._bootstrap>", line 1331, in _find_and_load_unlocked
       >   File "<frozen importlib._bootstrap>", line 935, in _load_unlocked
       >   File "<frozen importlib._bootstrap_external>", line 995, in exec_module
       >   File "<frozen importlib._bootstrap>", line 488, in _call_with_frames_removed
       >   File "/nix/store/18v5mwkikqr35mar7pfsdad631g1zjf8-python3.12-python-tree-sitter-org-nvim-0.24.3/lib/python3.12/site-packages/tree_sitter_org_nvim/__init__.py", line 1, in <module>
       >     from ._binding import language
       > ImportError: /nix/store/18v5mwkikqr35mar7pfsdad631g1zjf8-python3.12-python-tree-sitter-org-nvim-0.24.3/lib/python3.12/site-packages/tree_sitter_org_nvim/_binding.abi3.so: undefined symbol: tree_sitter_org_nvim
```
Adding a comment to the code to detail this.
