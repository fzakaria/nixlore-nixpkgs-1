From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] pre-commit: fix building on i686-linux
Date: Thu, 09 Jan 2025 06:02:17 +0000
Message-ID: <372178.rc1908210221@nixpkgs.nixlore.dev>
In-Reply-To: <372178.patch.c987893f350d@nixpkgs.nixlore.dev>
References: <372178@nixpkgs.nixlore.dev> <372178.patch.c987893f350d@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/372178#discussion_r1908210221
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/pr/pre-commit/package.nix b/pkgs/by-name/pr/pre-commit/package.nix
> @@ -46,26 +49,31 @@ buildPythonApplication rec {
> [...]
> +      pytest-env
> +      pytest-forked
> +      pytest-xdist
> +      pytestCheckHook
> +      re-assert
> +      cabal-install
> +    ]
> +    ++ lib.lists.optionals (!i686Linux) [

Use lib.optionals
