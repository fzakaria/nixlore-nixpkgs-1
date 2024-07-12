From: "dotlambda" <dotlambda@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] home-assistant: support ista_ecotrend component
Date: Fri, 12 Jul 2024 19:44:49 +0000
Message-ID: <326492.rc1676387762@nixpkgs.nixlore.dev>
In-Reply-To: <326492.r2175614203@nixpkgs.nixlore.dev>
References: <326492@nixpkgs.nixlore.dev> <326492.r2175614203@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/326492#discussion_r1676387762
X-GitHub-Login: dotlambda
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/pytest-dataset/default.nix b/pkgs/development/python-modules/pytest-dataset/default.nix
> @@ -0,0 +1,45 @@
> [...]
> +  src = fetchPypi {
> +    inherit pname version;
> +    hash = "sha256-FdAY9Ymzj2kECJNvopvOhKmha9n0zqOeOERw/3CSDLY=";
> +  };
> +
> +  postPatch = ''
> +    substituteInPlace setup.py \
> +      --replace-warn "setuptools_scm ~= 6.0" "setuptools_scm >= 6.0"

```suggestion
      --replace-fail "setuptools_scm ~= 6.0" "setuptools_scm >= 6.0"
```
