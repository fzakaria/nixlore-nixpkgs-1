From: "drupol" <drupol@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] hatch: clean, format and fix build
Date: Sun, 18 Aug 2024 08:24:18 +0000
Message-ID: <335539.rc1720922653@nixpkgs.nixlore.dev>
In-Reply-To: <335539.patch.cb0b3482892d@nixpkgs.nixlore.dev>
References: <335539@nixpkgs.nixlore.dev> <335539.patch.cb0b3482892d@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/335539#discussion_r1720922653
X-GitHub-Login: drupol
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ha/hatch/package.nix b/pkgs/by-name/ha/hatch/package.nix
> @@ -41,51 +47,70 @@ python3.pkgs.buildPythonApplication rec {
> [...]
> +    ++ (with python3.pkgs; [
> +      binary
> +      git
> +      pytestCheckHook
> +      pytest-mock
> +      pytest-xdist
> +      setuptools
> +    ]);

```suggestion
  nativeCheckInputs = with python3.pkgs; [
    binary
    git
    pytestCheckHook
    pytest-mock
    pytest-xdist
    setuptools
  ] ++ [ cargo ]
```
