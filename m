From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] python312Packages.gstools: init at 1.5.2; python312Packages.hankel: init at 1.2.2; python312Packages.pyevtk: init at 1.2.0
Date: Fri, 26 Jul 2024 21:46:30 +0000
Message-ID: <325617.rc1693632096@nixpkgs.nixlore.dev>
In-Reply-To: <325617.patch.b5d6c28116c3@nixpkgs.nixlore.dev>
References: <325617@nixpkgs.nixlore.dev> <325617.patch.b5d6c28116c3@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/325617#discussion_r1693632096
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/pyevtk/default.nix b/pkgs/development/python-modules/pyevtk/default.nix
> @@ -0,0 +1,37 @@
> [...]
> +    hash = "sha256-HrodoVxjREZiutgRJ3ZUrART29+gAZfpR9f4A4SRh4Q=";
> +  };
> +
> +  build-system = [ setuptools ];
> +  dependencies = [ pytest-runner numpy ];
> +
> +  pythonImportsCheck = [ "pyevtk" ];
> +  nativeCheckInputs = [ pytestCheckHook pytest-cov ];

```suggestion
  build-system = [ setuptools ];

  dependencies = [ numpy ];

  nativeCheckInputs = [ pytestCheckHook pytest-cov ];

  pythonImportsCheck = [ "pyevtk" ];
```
those deps are rather useless in nixpkgs
