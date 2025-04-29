From: "eljamm" <eljamm@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] python312Packages.doubleratchet: init at 1.1.0
Date: Tue, 29 Apr 2025 07:26:51 +0000
Message-ID: <402718.rc2065691244@nixpkgs.nixlore.dev>
In-Reply-To: <402718@nixpkgs.nixlore.dev>
References: <402718@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/402718#discussion_r2065691244
X-GitHub-Login: eljamm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/do/doubleratchet/package.nix b/pkgs/by-name/do/doubleratchet/package.nix
> @@ -0,0 +1,41 @@
> [...]
> +
> +  nativeBuildInputs = with python3Packages; [ setuptools ];
> +
> +  propagatedBuildInputs = with python3Packages; [
> +    cryptography
> +    pydantic
> +    typing-extensions
> +  ];

See [contributing guidelines for python](https://github.com/NixOS/nixpkgs/blob/master/doc/languages-frameworks/python.section.md#contributing-guidelines-contributing-guidelines) and [handling dependencies](https://github.com/NixOS/nixpkgs/blob/master/doc/languages-frameworks/python.section.md#handling-dependencies-handling-dependencies):

> The two parameters, `pyproject` and `build-system` are set to avoid the legacy setuptools/distutils build.

```suggestion
  build-system = [
    setuptools
  ];

  dependencies = [
    cryptography
    pydantic
    typing-extensions
  ];
```
