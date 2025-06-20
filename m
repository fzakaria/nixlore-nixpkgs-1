From: "dotlambda" <dotlambda@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] python313Packages.flask-security: fix python 3.13 compat
Date: Fri, 20 Jun 2025 17:27:01 +0000
Message-ID: <418456.rc2159421028@nixpkgs.nixlore.dev>
In-Reply-To: <418456.patch.51e4bf74fe96@nixpkgs.nixlore.dev>
References: <418456@nixpkgs.nixlore.dev> <418456.patch.51e4bf74fe96@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/418456#discussion_r2159421028
X-GitHub-Login: dotlambda
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/flask-security/default.nix b/pkgs/development/python-modules/flask-security/default.nix
> @@ -111,15 +111,15 @@ buildPythonPackage rec {
> [...]
>        zxcvbn
>      ]
>      ++ optional-dependencies.babel
>      ++ optional-dependencies.common
>      ++ optional-dependencies.fsqla
> -    ++ optional-dependencies.mfa;
> +    ++ optional-dependencies.mfa
> +    ++ lib.optionals (pythonOlder "3.12") [ pony ];

https://github.com/pallets-eco/flask-security/blob/e386da617ffff93af5b3f41480d4a896468cf3e5/pyproject.toml#L78 says
```suggestion
    ++ lib.optionals (pythonOlder "3.11") [ pony ];
```
Can we just drop it completely?
