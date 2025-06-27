From: "jherland" <jherland@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] fawltydeps: init at 0.20.0
Date: Fri, 27 Jun 2025 19:15:07 +0000
Message-ID: <420483.rc2172706046@nixpkgs.nixlore.dev>
In-Reply-To: <420483.patch.591a9fba70f6@nixpkgs.nixlore.dev>
References: <420483@nixpkgs.nixlore.dev> <420483.patch.591a9fba70f6@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/420483#discussion_r2172706046
X-GitHub-Login: jherland
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/fa/fawltydeps/package.nix b/pkgs/by-name/fa/fawltydeps/package.nix
> @@ -0,0 +1,57 @@
> [...]
> +    "tests/test_install_deps.py"
> +    "tests/test_local_env.py"
> +    "tests/test_packages.py"
> +    "tests/test_resolver.py"
> +    "tests/test_settings.py"
> +    "tests/test_traverse_project.py"
> +    "tests/test_types.py"
> +  ];

I played around with the nix expression a bit, and I'm able to make it build with these changes:

```suggestion
  nativeCheckInputs = with python3Packages; [
    pytestCheckHook
    hypothesis
  ];

  disabledTestPaths = [
    # Disable tests that require network
    "tests/test_install_deps.py"
    "tests/test_resolver.py"
  ];

  pythonImportsCheck = [ "fawltydeps" ];
```
