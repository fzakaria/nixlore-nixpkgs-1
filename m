From: "Sigmanificient" <Sigmanificient@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] regrippy: init at 2.0.1
Date: Fri, 30 May 2025 15:40:50 +0000
Message-ID: <412366.rc2116156511@nixpkgs.nixlore.dev>
In-Reply-To: <412366.patch.f76e058136cc@nixpkgs.nixlore.dev>
References: <412366@nixpkgs.nixlore.dev> <412366.patch.f76e058136cc@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/412366#discussion_r2116156511
X-GitHub-Login: Sigmanificient
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/re/regrippy/package.nix b/pkgs/by-name/re/regrippy/package.nix
> @@ -0,0 +1,34 @@
> [...]
> +  };
> +
> +  propagatedBuildInputs = [
> +    python3.pkgs.importlib-resources
> +    python3.pkgs.pytest
> +    python3.pkgs.python-registry
> +    python3.pkgs.setuptools
> +  ];

This should be split into `build-system` and `dependencies`:
```suggestion
  build-system = [ python3.pkgs.setuptools ];

  dependencies = [
    python3.pkgs.importlib-resources
    python3.pkgs.python-registry
  ];
```
