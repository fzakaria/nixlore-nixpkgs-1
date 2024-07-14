From: "mweinelt" <mweinelt@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] python311Packages.knocki: init at 0.3.1
Date: Sun, 14 Jul 2024 23:50:34 +0000
Message-ID: <326900.rc1677230360@nixpkgs.nixlore.dev>
In-Reply-To: <326900.patch.719efe45a8c4@nixpkgs.nixlore.dev>
References: <326900@nixpkgs.nixlore.dev> <326900.patch.719efe45a8c4@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/326900#discussion_r1677230360
X-GitHub-Login: mweinelt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/knocki/default.nix b/pkgs/development/python-modules/knocki/default.nix
> @@ -0,0 +1,62 @@
> [...]
> +  ];
> +
> +  dependencies = [
> +    aiohttp
> +    mashumaro
> +    orjson
> +    yarl
> +  ];

```suggestion
  postPatch = ''
    substituteInPlace pyproject.toml \
      --replace-fail "addopts = \"--cov\"" ""
  '';

  build-system = [ poetry-core ];

  dependencies = [
    aiohttp
    mashumaro
    orjson
    yarl
  ];

  nativeCheckInputs = [
    aioresponses
    pytestCheckHook
    pytest-aiohttp
    syrupy
  ];
```

Bringing them into the order as they are used, which is

- patch
- build
- test
