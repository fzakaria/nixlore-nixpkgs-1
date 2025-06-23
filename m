From: "wulpine" <wulpine@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] python3Packages.control: init at 0.10.1
Date: Mon, 23 Jun 2025 09:20:25 +0000
Message-ID: <417209.rc2161129631@nixpkgs.nixlore.dev>
In-Reply-To: <417209.patch.337a911d3ba4@nixpkgs.nixlore.dev>
References: <417209@nixpkgs.nixlore.dev> <417209.patch.337a911d3ba4@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/417209#discussion_r2161129631
X-GitHub-Login: wulpine
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/control/default.nix b/pkgs/development/python-modules/control/default.nix
> @@ -0,0 +1,47 @@
> [...]
> +  ];
> +
> +  dependencies = [
> +    numpy
> +    scipy
> +    matplotlib
> +  ];
> +

```suggestion

optional-dependencies = {
  # slycot is not in nixpkgs
  # slycot = [ slycot ];
  cvxopt = [ cvxopt ];
};

```
based on pyproject.toml:
```toml
[project.optional-dependencies]
test = ["pytest", "pytest-timeout", "ruff"]
slycot = [ "slycot>=0.4.0" ]
cvxopt = [ "cvxopt>=1.2.0" ]
```
