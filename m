From: "GaetanLepage" <GaetanLepage@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] [python] fix 3.13 support for pylsp and dev tools
Date: Wed, 01 Jan 2025 01:17:10 +0000
Message-ID: <369668.rc1900303678@nixpkgs.nixlore.dev>
In-Reply-To: <369668.patch.3e51ea925301@nixpkgs.nixlore.dev>
References: <369668@nixpkgs.nixlore.dev> <369668.patch.3e51ea925301@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/369668#discussion_r1900303678
X-GitHub-Login: GaetanLepage
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/python-lsp-server/default.nix b/pkgs/development/python-modules/python-lsp-server/default.nix
> @@ -127,9 +128,14 @@ buildPythonPackage rec {
> [...]
> -  '';
> +  preCheck =
> +    ''
> +      export HOME=$(mktemp -d);
> +    ''
> +    # https://github.com/python-lsp/python-lsp-server/issues/605
> +    + lib.optionalString (pythonAtLeast "3.13") ''
> +      substituteInPlace test/conftest.py --replace logging.DEBUG logging.INFO

```suggestion
      substituteInPlace test/conftest.py --replace-fail logging.DEBUG logging.INFO
```
