From: "GaetanLepage" <GaetanLepage@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] [python312Packages.]colcon: init at 0.19.0
Date: Mon, 07 Apr 2025 08:23:32 +0000
Message-ID: <396754.rc2030712374@nixpkgs.nixlore.dev>
In-Reply-To: <396754.patch.a0ee269bc072@nixpkgs.nixlore.dev>
References: <396754@nixpkgs.nixlore.dev> <396754.patch.a0ee269bc072@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/396754#discussion_r2030712374
X-GitHub-Login: GaetanLepage
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/colcon/default.nix b/pkgs/development/python-modules/colcon/default.nix
> @@ -0,0 +1,53 @@
> [...]
> +    pytestCheckHook
> +  ];
> +
> +  # Skip the linter and spell check tests that require additional dependencies
> +  pytestFlagsArray = [
> +    "--ignore=test/test_flake8.py"
> +    "--ignore=test/test_spell_check.py"
> +  ];

```suggestion
  disabledTestPaths = [
    # Skip the linter and spell check tests that require additional dependencies
    "test/test_flake8.py"
    "test/test_spell_check.py"
  ];
```
