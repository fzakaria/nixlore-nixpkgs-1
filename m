From: "natsukium" <natsukium@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python312Packages.lox: init at 0.12.0
Date: Thu, 01 Aug 2024 09:52:24 +0000
Message-ID: <331174.rc1699867216@nixpkgs.nixlore.dev>
In-Reply-To: <331174.patch.73ed2b1a298e@nixpkgs.nixlore.dev>
References: <331174@nixpkgs.nixlore.dev> <331174.patch.73ed2b1a298e@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/331174#discussion_r1699867216
X-GitHub-Login: natsukium
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/lox/default.nix b/pkgs/development/python-modules/lox/default.nix
> @@ -0,0 +1,50 @@
> [...]
> +  };
> +
> +  build-system = [ setuptools ];
> +
> +  dependencies = [
> +    pathos
> +    sphinx-rtd-theme # upstream package lists this as a runtime dep
> +  ];

```suggestion
  pythonRemoveDeps = [ "sphinx_rtd_theme" ];

  dependencies = [ pathos ];
```
We can use `pythonRelaxDepsHook` to remove the wrong requirements.

https://github.com/NixOS/nixpkgs/blob/master/doc/languages-frameworks/python.section.md#using-pythonrelaxdepshook-using-pythonrelaxdepshook
