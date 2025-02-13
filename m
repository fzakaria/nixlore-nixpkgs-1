From: "flokli" <flokli@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python312Packages.ipylab: init at 1.0.0
Date: Thu, 13 Feb 2025 16:42:13 +0000
Message-ID: <381707.rc1954858103@nixpkgs.nixlore.dev>
In-Reply-To: <381707.rc1954255213@nixpkgs.nixlore.dev>
References: <381707@nixpkgs.nixlore.dev> <381707.rc1954255213@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/381707#discussion_r1954858103
X-GitHub-Login: flokli
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/ipylab/default.nix b/pkgs/development/python-modules/ipylab/default.nix
> @@ -0,0 +1,54 @@
> [...]
> +    hatch-nodejs-version
> +    ipywidgets
> +    numpy
> +    pillow
> +  ];
> +
> +  pythonImportsCheck = [ "ipylab" ];
> +

There's no tests, also see the sources:

```
pytest flags: -m pytest
============================= test session starts ==============================
platform linux -- Python 3.12.8, pytest-8.3.4, pluggy-1.5.0
rootdir: /build/ipylab-1.0.0
configfile: pyproject.toml
plugins: anyio-4.8.0
collected 0 items                                                              

============================ no tests ran in 0.01s =============================
error: build of '/nix/store/0118143jhjiiyf4rz07nmdy82dlr0svm-python3.12-ipylab-1.0.0.drv'  failed: builder for '/nix/store/0118143jhjiiyf4rz07nmdy82dlr0svm-python3.12-ipylab-1.0.0.drv' failed with exit code 5
```
