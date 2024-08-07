From: "natsukium" <natsukium@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python312Packages.lox: init at 0.12.0
Date: Wed, 07 Aug 2024 08:07:21 +0000
Message-ID: <331174.rc1706571222@nixpkgs.nixlore.dev>
In-Reply-To: <331174.patch.73ed2b1a298e@nixpkgs.nixlore.dev>
References: <331174@nixpkgs.nixlore.dev> <331174.patch.73ed2b1a298e@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/331174#discussion_r1706571222
X-GitHub-Login: natsukium
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/lox/default.nix b/pkgs/development/python-modules/lox/default.nix
> @@ -0,0 +1,57 @@
> [...]
> +
> +  dependencies = [ pathos ];
> +
> +  pythonRemoveDeps = [ "sphinx-rtd-theme" ];
> +
> +  # setup.py requires pytest-runner for setuptools, which is wrong
> +  postPatch = ''
> +    substituteInPlace setup.py --replace '"pytest-runner",' ""

```suggestion
    substituteInPlace setup.py --replace-fail '"pytest-runner",' ""
```
