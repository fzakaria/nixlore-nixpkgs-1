From: "adfaure" <adfaure@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] python3Packages.tree-sitter-grammars: init at 0.22.5
Date: Sat, 07 Dec 2024 13:24:49 +0000
Message-ID: <320783.rc1874416099@nixpkgs.nixlore.dev>
In-Reply-To: <320783.rc1874119897@nixpkgs.nixlore.dev>
References: <320783@nixpkgs.nixlore.dev> <320783.rc1874119897@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/320783#discussion_r1874416099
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

The `pytestCheckHook` uses the command `python -m pytest`, and as explained in [this comment](https://github.com/NixOS/nixpkgs/issues/255262), this command adds the current directory to the search path. As a result, we end up executing tests for source files that do not contain the required shared object (and thus, failing the tests).

Looking at all the links in issue #255262, there are several ways to address this problem. A few examples include:
 - Removing the source files (this is the approach we use).
 - Using an alternative test command (e.g., pytest).
