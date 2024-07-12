From: "mweinelt" <mweinelt@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] home-assistant: support ista_ecotrend component
Date: Fri, 12 Jul 2024 11:11:47 +0000
Message-ID: <326492.rc1675697693@nixpkgs.nixlore.dev>
In-Reply-To: <326492.patch.5c1ee085cd75@nixpkgs.nixlore.dev>
References: <326492@nixpkgs.nixlore.dev> <326492.patch.5c1ee085cd75@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/326492#discussion_r1675697693
X-GitHub-Login: mweinelt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/pyecotrend-ista/default.nix b/pkgs/development/python-modules/pyecotrend-ista/default.nix
> @@ -0,0 +1,57 @@
> [...]
> +  dependencies = [
> +    dataclasses-json
> +    requests
> +  ];
> +
> +  nativeCheckInputs = [
> +    pytestCheckHook
> +    pytest-cov

We don't care about test coverage. Remove the dependency and patch it out

```nix
  src = {
    ...
  };

  postPatch = ''
    sed -i "/addopts =/d" pyproject.toml
  '';
```

https://github.com/Ludy87/pyecotrend-ista/blob/main/pyproject.toml#L24
