From: "sarahec" <sarahec@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] python312Packages.plotly: cleanup, enable checks on darwin
Date: Thu, 10 Oct 2024 16:12:29 +0000
Message-ID: <347763.rc1795742453@nixpkgs.nixlore.dev>
In-Reply-To: <347763.patch.20664a4fb51c@nixpkgs.nixlore.dev>
References: <347763@nixpkgs.nixlore.dev> <347763.patch.20664a4fb51c@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/347763#discussion_r1795742453
X-GitHub-Login: sarahec
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/plotly/default.nix b/pkgs/development/python-modules/plotly/default.nix
> @@ -75,54 +74,22 @@ buildPythonPackage rec {
> [...]
> +    # lazy loading error, could it be the sandbox PYTHONPATH?
> +    # AssertionError: assert "plotly" not in sys.modules
> +    "test_dependencies_not_imported"
> +    "test_lazy_imports"
> +  ];
> +  disabledTestPaths = [
> +    # unable to locate orca binary
> +    "plotly/tests/test_orca/"

Nice
