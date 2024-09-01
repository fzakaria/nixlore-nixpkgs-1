From: "mweinelt" <mweinelt@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] python3Packages.cyclonedds-python: init at 0.10.5
Date: Sun, 01 Sep 2024 00:15:15 +0000
Message-ID: <322015.rc1739938173@nixpkgs.nixlore.dev>
In-Reply-To: <322015.patch.fc2d3db3d52c@nixpkgs.nixlore.dev>
References: <322015@nixpkgs.nixlore.dev> <322015.patch.fc2d3db3d52c@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/322015#discussion_r1739938173
X-GitHub-Login: mweinelt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/cyclonedds-python/default.nix b/pkgs/development/python-modules/cyclonedds-python/default.nix
> @@ -0,0 +1,50 @@
> [...]
> +    rev = "refs/tags/${version}";
> +    hash = "sha256-MN3Z5gqsD+cr5Awmsia9+uCHL/a2KQP2uMS13rVc1Hw=";
> +  };
> +
> +  postPatch = ''
> +    sed -i 's/^addopts.*/addopts = "-ra --import-mode=importlib"/' pyproject.toml
> +    sed -i '/^required_plugins/ s/pytest-cov//' pyproject.toml
> +  '';

```suggestion
```

We now have `pytest-cov-stub` instead, which you can add to `nativeCheckInputs`.
