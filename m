From: "GaetanLepage" <GaetanLepage@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] python311Packages.keras: 3.2.1 -> 3.3.3
Date: Fri, 19 Jan 2024 15:33:47 +0000
Message-ID: <281128.rc1459211000@nixpkgs.nixlore.dev>
In-Reply-To: <281128.rc1452770948@nixpkgs.nixlore.dev>
References: <281128@nixpkgs.nixlore.dev> <281128.rc1452770948@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/281128#discussion_r1459211000
X-GitHub-Login: GaetanLepage
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/namex/default.nix b/pkgs/development/python-modules/namex/default.nix
> @@ -0,0 +1,34 @@
> [...]
> +    setuptools
> +    wheel
> +  ];
> +
> +  pythonImportsCheck = [ "namex" ];
> +
> +  # This packages has no tests.
> +  doCheck = false;

You will find many examples of python packages explicitly disabling `doCheck` when there are no tests:
```
❯ rg "doCheck = false;" pkgs/development/python-modules -c | wc -l
2349
```
