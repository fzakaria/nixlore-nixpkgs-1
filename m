From: "emilazy" <emilazy@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] python312Packages.chart-studio: Remove nose dependency
Date: Fri, 26 Jul 2024 22:47:24 +0000
Message-ID: <330248.rc1693661685@nixpkgs.nixlore.dev>
In-Reply-To: <330248.patch.55e56b8e841a@nixpkgs.nixlore.dev>
References: <330248@nixpkgs.nixlore.dev> <330248.patch.55e56b8e841a@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/330248#discussion_r1693661685
X-GitHub-Login: emilazy
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/chart-studio/default.nix b/pkgs/development/python-modules/chart-studio/default.nix
> @@ -3,53 +3,57 @@
> [...]
> -  six,
> +  pytestCheckHook,
>  }:
>  
>  buildPythonPackage rec {
>    pname = "chart-studio";
> -  version = "5.22.0";
> +  version = "5.23.0-unstable-2024-07-23";

```suggestion
  version = "1.1.0-unstable-2024-07-23";
```

The `version` here is the version of the `plotly` package that happens to share a repository with this; the latest PyPI release is actually [1.1.0](https://pypi.org/project/chart-studio/). We should use the versioning scheme of the actual package to avoid confusing users here.
