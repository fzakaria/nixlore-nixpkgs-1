From: "fabaff" <fabaff@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] python311Packages.python-idzip init at 0.3.9
Date: Thu, 15 Feb 2024 13:58:44 +0000
Message-ID: <289044.rc1491051337@nixpkgs.nixlore.dev>
In-Reply-To: <289044.patch.fa6812067d31@nixpkgs.nixlore.dev>
References: <289044@nixpkgs.nixlore.dev> <289044.patch.fa6812067d31@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/289044#discussion_r1491051337
X-GitHub-Login: fabaff
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/python-idzip/default.nix b/pkgs/development/python-modules/python-idzip/default.nix
> @@ -0,0 +1,63 @@
> [...]
> +, setuptools
> +
> +, pytestCheckHook
> +, pytest-cov
> +}:
> +buildPythonPackage rec {
> +  pname = "python-idzip";
> +  version = "0.3.9";

```suggestion
  version = "0.3.9";
  pyproject = true;

  disabled = pythonOlder "3.7";

```

I suggest to limit the module to the Python releases which are not EoL.
