From: "gador" <gador@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] python313Packages.flask-security: fix python 3.13 compat
Date: Fri, 20 Jun 2025 18:16:11 +0000
Message-ID: <418456.rc2159478015@nixpkgs.nixlore.dev>
In-Reply-To: <418456.rc2159421028@nixpkgs.nixlore.dev>
References: <418456@nixpkgs.nixlore.dev> <418456.rc2159421028@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/418456#discussion_r2159478015
X-GitHub-Login: gador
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

~only if we don't want to build it for python 3.11 anymore~
EDIT: My bad. Didn't see the "<". Yeah, I guess we could drop pony
