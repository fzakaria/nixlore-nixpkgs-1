From: "natsukium" <natsukium@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 000/100] brainflow: init at 5.12.1
Date: Thu, 04 Jul 2024 00:56:12 +0000
Message-ID: <303718.rc1664949348@nixpkgs.nixlore.dev>
In-Reply-To: <303718.r2157706774@nixpkgs.nixlore.dev>
References: <303718@nixpkgs.nixlore.dev> <303718.r2157706774@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/303718#discussion_r1664949348
X-GitHub-Login: natsukium
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/brainflow/default.nix b/pkgs/development/python-modules/brainflow/default.nix
> @@ -0,0 +1,65 @@
> [...]
> +
> +      propagatedBuildInputs = finalAttrs.propagatedBuildInputs ++ [ typish ];
> +
> +      disabledTestPaths = [
> +        "tests/test_functions/test_get_type.py"
> +        "tests/test_functions/test_py_type.py"
> +      ];
> +    }))

```suggestion
  nptyping
```
Overridden packages cannot be added to dependencies because PYTHONPATH will cause conflicts.

> Only unversioned attributes (e.g. pydantic, but not pypdantic_1) can be included in dependencies, since due to PYTHONPATH limitations we can only ever support a single version for libraries without running into duplicate module name conflicts.

https://github.com/NixOS/nixpkgs/blob/master/doc/languages-frameworks/python.section.md#contributing-guidelines-contributing-guidelines

Please use `pythonRelaxDepsHook` if necessary.
https://github.com/NixOS/nixpkgs/blob/master/doc/languages-frameworks/python.section.md#using-pythonrelaxdepshook-using-pythonrelaxdepshook
