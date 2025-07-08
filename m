From: "zhaofengli" <zhaofengli@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/12] python312Packages.svgdigitizer: init at 0.12.6
Date: Tue, 08 Jul 2025 17:25:52 +0000
Message-ID: <423464.rc2193066597@nixpkgs.nixlore.dev>
In-Reply-To: <423464.patch.42cbb4f64d27@nixpkgs.nixlore.dev>
References: <423464@nixpkgs.nixlore.dev> <423464.patch.42cbb4f64d27@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/423464#discussion_r2193066597
X-GitHub-Login: zhaofengli
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/svgdigitizer/default.nix b/pkgs/development/python-modules/svgdigitizer/default.nix
> @@ -0,0 +1,66 @@
> [...]
> +    scipy
> +    svg-path
> +    svgpathtools
> +    svgwrite
> +  ];
> +
> +  # no tests
> +  doCheck = false;

This runs all sample code in the docstrings. There are a whole bunch of [other tests](https://github.com/echemdb/svgdigitizer/blob/4cdbb8e076aedd21e9ffb4c8ebed5419b7b23040/.github/workflows/test.yml) but they may be cumbersome to run. I think running the doctests is good enough.

```suggestion
  nativeCheckInputs = [
    pytestCheckHook
  ];

  pytestFlags = [
    "--doctest-modules"
    "svgdigitizer"
  ];
```
