From: "mweinelt" <mweinelt@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python312Packages.colcon-argcomplete: init at 0.3.3
Date: Fri, 18 Apr 2025 03:16:41 +0000
Message-ID: <397139.rc2049946729@nixpkgs.nixlore.dev>
In-Reply-To: <397139.patch.7ebc598a9695@nixpkgs.nixlore.dev>
References: <397139@nixpkgs.nixlore.dev> <397139.patch.7ebc598a9695@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/397139#discussion_r2049946729
X-GitHub-Login: mweinelt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/colcon-argcomplete/default.nix b/pkgs/development/python-modules/colcon-argcomplete/default.nix
> @@ -0,0 +1,48 @@
> [...]
> +
> +  nativeCheckInputs = [
> +    pytestCheckHook
> +    pytest-cov-stub
> +    pytest-repeat
> +    pytest-rerunfailures
> +  ];
> +  doCheck = true;

```suggestion

  nativeCheckInputs = [
    pytestCheckHook
    pytest-cov-stub
    pytest-repeat
    pytest-rerunfailures
  ];
 
  disabledTestPaths = [
    "test/test_flake8.py"
    "test/test_spell_check.py"
  ];

```

- `doCheck` is always true in Python packages.
- Use `disabledTestPaths` with `pytestCheckHook`
- Add a short comment, why we're disabling these tests
