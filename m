From: "mweinelt" <mweinelt@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] Add home-assistant custom component rct-power
Date: Sun, 11 May 2025 20:49:34 +0000
Message-ID: <405715.rc2083618334@nixpkgs.nixlore.dev>
In-Reply-To: <405715.patch.ad8ef7cf1a69@nixpkgs.nixlore.dev>
References: <405715@nixpkgs.nixlore.dev> <405715.patch.ad8ef7cf1a69@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/405715#discussion_r2083618334
X-GitHub-Login: mweinelt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/rctclient/default.nix b/pkgs/development/python-modules/rctclient/default.nix
> @@ -0,0 +1,34 @@
> [...]
> +    hash = "sha256-QPla5h8wSM9Ynj44Uwc1a2yAnu8TXbyBWzVHQeW6jnI=";
> +  };
> +
> +  build-system = [ setuptools ];
> +
> +  optional-dependencies.cli = [ click ];
> +
> +  pythonImportsCheck = [ "rctclient" ];

```suggestion
  pythonImportsCheck = [ "rctclient" ];

  nativeCheckInputs = [ pytestCheckHook ];
```

Enable the tests for this package.
