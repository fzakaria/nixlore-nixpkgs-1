From: "fabaff" <fabaff@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python3Packages.brian2: fix build
Date: Wed, 13 Nov 2024 19:27:48 +0000
Message-ID: <355662.rc1841046690@nixpkgs.nixlore.dev>
In-Reply-To: <355662.patch.f70f1c7be0c7@nixpkgs.nixlore.dev>
References: <355662@nixpkgs.nixlore.dev> <355662.patch.f70f1c7be0c7@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/355662#discussion_r1841046690
X-GitHub-Login: fabaff
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/brian2/default.nix b/pkgs/development/python-modules/brian2/default.nix
> @@ -23,14 +26,32 @@ buildPythonPackage rec {
> [...]
> +    substituteInPlace pyproject.toml \
> +      --replace-fail "numpy>=2.0.0rc1" "numpy"
> +
> +    substituteInPlace brian2/codegen/cpp_prefs.py \
> +      --replace-fail "distutils" "setuptools._distutils"
> +  '';
> +
>    build-system = [ setuptools ];

See https://github.com/brian-team/brian2/blob/2.7.1/pyproject.toml#L68

```suggestion
  build-system = [ setuptools-scm ];
```
