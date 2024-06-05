From: "Moraxyc" <Moraxyc@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python312Packages.loguru-logging-intercept: init at 0.1.4
Date: Wed, 05 Jun 2024 07:23:20 +0000
Message-ID: <317359.rc1627136859@nixpkgs.nixlore.dev>
In-Reply-To: <317359.patch.5219bcedc3ac@nixpkgs.nixlore.dev>
References: <317359@nixpkgs.nixlore.dev> <317359.patch.5219bcedc3ac@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/317359#discussion_r1627136859
X-GitHub-Login: Moraxyc
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/loguru-logging-intercept/default.nix b/pkgs/development/python-modules/loguru-logging-intercept/default.nix
> @@ -0,0 +1,30 @@
> [...]
> +  src = fetchFromGitHub {
> +    owner = "MatthewScholefield";
> +    repo = "loguru-logging-intercept";
> +    rev = "9252ac889d4af08fd11d760d92d56a9de93a004a";
> +    hash = "sha256-lHACnXhXblNfzBYZ/3BTVupp6b9257jDN5kY3xvfVUg=";
> +  };
> +
> +  build-system = [ setuptools ];

```suggestion
  pyproject = true;

  build-system = [ setuptools ];
```

Please add `pyproject = true` to avoid the legacy build.

> Note that the pyproject format falls back to using setuptools, so you can use pyproject = true even if the package only has a setup.py.

https://github.com/NixOS/nixpkgs/blob/master/doc/languages-frameworks/python.section.md#buildpythonpackage-parameters-buildpythonpackage-parameters
