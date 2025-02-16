From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/6] weblate: 5.9.2 -> 5.10
Date: Sun, 16 Feb 2025 12:01:44 +0000
Message-ID: <382341.rc1957309418@nixpkgs.nixlore.dev>
In-Reply-To: <382341.patch.c559ae7ea43c@nixpkgs.nixlore.dev>
References: <382341@nixpkgs.nixlore.dev> <382341.patch.c559ae7ea43c@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/382341#discussion_r1957309418
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/we/weblate/package.nix b/pkgs/by-name/we/weblate/package.nix
> @@ -39,15 +40,15 @@ python.pkgs.buildPythonApplication rec {
> [...]
>  
>    patches = [
>      # FIXME This shouldn't be necessary and probably has to do with some dependency mismatch.
>      ./cache.lock.patch
>    ];
>  
> -  build-system = with python.pkgs; [ setuptools ];
> +  build-system = [ gettext ] ++ (with python.pkgs; [ setuptools ]);

gettext should go into nativeBuildInputs intead. build-system is specifically for that setting in pyproject.toml or comparable
