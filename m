From: "GaetanLepage" <GaetanLepage@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] apache-beam: 2.61.0 -> 2.62.0
Date: Wed, 05 Feb 2025 23:00:00 +0000
Message-ID: <379201.rc1943790711@nixpkgs.nixlore.dev>
In-Reply-To: <379201.patch.6e5f23d1e057@nixpkgs.nixlore.dev>
References: <379201@nixpkgs.nixlore.dev> <379201.patch.6e5f23d1e057@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/379201#discussion_r1943790711
X-GitHub-Login: GaetanLepage
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/apache-beam/default.nix b/pkgs/development/python-modules/apache-beam/default.nix
> @@ -125,6 +126,18 @@ buildPythonPackage rec {
> [...]
> +      --replace-fail "mypy-protobuf==3.5.0" "mypy-protobuf" \
> +      --replace-fail "numpy>=1.14.3,<2.3.0" "numpy"
> +
> +    substituteInPlace setup.py \
> +      --replace-fail "  copy_tests_from_docs()" ""
> +  '';
> +
>    pythonImportsCheck = [ "apache_beam" ];

```suggestion

  __darwinAllowLocalNetworking = true;

```
