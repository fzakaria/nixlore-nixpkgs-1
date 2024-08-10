From: "natsukium" <natsukium@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python312Packages.pytest-docker: init at 3.1.1
Date: Sat, 10 Aug 2024 01:11:09 +0000
Message-ID: <331359.rc1712448404@nixpkgs.nixlore.dev>
In-Reply-To: <331359.patch.357094c16fbf@nixpkgs.nixlore.dev>
References: <331359@nixpkgs.nixlore.dev> <331359.patch.357094c16fbf@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/331359#discussion_r1712448404
X-GitHub-Login: natsukium
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/pytest-docker/default.nix b/pkgs/development/python-modules/pytest-docker/default.nix
> @@ -0,0 +1,71 @@
> [...]
> +    pytestCheckHook
> +    mypy
> +    pytest-mypy
> +    pytest-pycodestyle
> +    pytest-pylint
> +    requests
> +    types-requests
> +    types-setuptools

```suggestion
    pytestCheckHook
    requests
```
We don't need static analysis because we test to make sure it works correctly.
Please remove the pytest flag with postPatch or something.
```nix
postPatch = ''
  sed -i "/addopts =/d" setup.cfg
'';
```
