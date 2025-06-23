From: "wulpine" <wulpine@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] python3Packages.control: init at 0.10.1
Date: Mon, 23 Jun 2025 09:38:10 +0000
Message-ID: <417209.rc2161165260@nixpkgs.nixlore.dev>
In-Reply-To: <417209.patch.337a911d3ba4@nixpkgs.nixlore.dev>
References: <417209@nixpkgs.nixlore.dev> <417209.patch.337a911d3ba4@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/417209#discussion_r2161165260
X-GitHub-Login: wulpine
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/control/default.nix b/pkgs/development/python-modules/control/default.nix
> @@ -0,0 +1,47 @@
> [...]
> +    numpy
> +    scipy
> +    matplotlib
> +  ];
> +
> +  pythonImportsCheck = [ "control" ];
> +
> +  nativeCheckInputs = [ pytestCheckHook ];

```suggestion
  nativeCheckInputs = [
    cvxopt
    pytest-timeout
    pytestCheckHook
  ];
```
pytest-timeout added based on pyproject.toml and the warning during tests:
```
control/tests/rlocus_test.py:151
  /build/source/control/tests/rlocus_test.py:151: PytestUnknownMarkWarning: Unknown pytest.mark.timeout - is this a typo?  You can register custom marks to avoid this warning - for details, see https://docs.pytest.org/en/stable/how-to/mark.html
    @pytest.mark.timeout(2)
```
