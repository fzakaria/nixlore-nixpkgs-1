From: "yajo" <yajo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python3Packages.whool: init at 1.0.1
Date: Wed, 24 Jul 2024 12:39:54 +0000
Message-ID: <327887.rc1689720745@nixpkgs.nixlore.dev>
In-Reply-To: <327887.rc1689407943@nixpkgs.nixlore.dev>
References: <327887@nixpkgs.nixlore.dev> <327887.rc1689407943@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/327887#discussion_r1689720745
X-GitHub-Login: yajo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/whool/default.nix b/pkgs/development/python-modules/whool/default.nix
> @@ -0,0 +1,55 @@
> [...]
> +  dependencies = [
> +    manifestoo-core
> +    wheel
> +  ] ++ lib.optionals (pythonOlder "3.11") [
> +    tomli
> +  ] ++ lib.optionals (pythonOlder "3.8") [
> +    importlib-metadata
> +  ];

However, given there are downstream projects such as https://github.com/cachix/nixpkgs-python/ that still support those, don't you think it's good to have this specification here? Just like upstream has those markers in their pyproject.toml.

FWIW in the Odoo world, it's common to support deployments for more time than one would expect...
