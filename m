From: "natsukium" <natsukium@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] cruft: init at 2.15.0
Date: Mon, 14 Oct 2024 08:01:08 +0000
Message-ID: <299346.rc1798943652@nixpkgs.nixlore.dev>
In-Reply-To: <299346@nixpkgs.nixlore.dev>
References: <299346@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/299346#discussion_r1798943652
X-GitHub-Login: natsukium
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/cruft/default.nix b/pkgs/development/python-modules/cruft/default.nix
> @@ -0,0 +1,65 @@
> [...]
> +    (pytestCheckHook.override { pytest = pytest_7; })
> +  ];
> +
> +  propagatedBuildInputs = [
> +    cookiecutter
> +    gitpython
> +    typer
> +  ];

```suggestion
    click
  ] ++ lib.optional (pythonOlder "3.11") toml;
```
If this package is a library, please add `toml` to support `python310Packages.cruft` and so on.
https://github.com/cruft/cruft/blob/c9f678a974484215273e8615ee2e121938febb72/pyproject.toml#L9-L17
