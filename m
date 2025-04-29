From: "eljamm" <eljamm@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python3Packages.highctidh: init at 1.0.2025051200
Date: Tue, 29 Apr 2025 15:29:43 +0000
Message-ID: <402850.rc2066829558@nixpkgs.nixlore.dev>
In-Reply-To: <402850@nixpkgs.nixlore.dev>
References: <402850@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/402850#discussion_r2066829558
X-GitHub-Login: eljamm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/hi/highctidh/package.nix b/pkgs/by-name/hi/highctidh/package.nix
> @@ -0,0 +1,35 @@
> [...]
> +    hash = "sha256-TyD5KzUz89RBxsSZeJYOkIzD29DF0BjizpMnsTpFOHI=";
> +  };
> +
> +  sourceRoot = "${src.name}/src";
> +
> +  nativeBuildInputs = with python3Packages; [
> +    setuptools
> +  ];

See [contributing guidelines for python](https://github.com/NixOS/nixpkgs/blob/master/doc/languages-frameworks/python.section.md#contributing-guidelines-contributing-guidelines) and [handling dependencies](https://github.com/NixOS/nixpkgs/blob/master/doc/languages-frameworks/python.section.md#handling-dependencies-handling-dependencies):

> The two parameters, `pyproject` and `build-system` are set to avoid the legacy setuptools/distutils build.

```suggestion
  build-system = [
    setuptools
  ];
```
