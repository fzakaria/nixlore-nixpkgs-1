From: "mweinelt" <mweinelt@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/43] [python-updates] Various updates, setuptools stabilization
Date: Tue, 06 Aug 2024 12:06:20 +0000
Message-ID: <332685.rc1705419609@nixpkgs.nixlore.dev>
In-Reply-To: <332685.rc1705408969@nixpkgs.nixlore.dev>
References: <332685@nixpkgs.nixlore.dev> <332685.rc1705408969@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/332685#discussion_r1705419609
X-GitHub-Login: mweinelt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/sqlalchemy/default.nix b/pkgs/development/python-modules/sqlalchemy/default.nix
> @@ -50,11 +50,14 @@ buildPythonPackage rec {
> [...]
> +    hash = "sha256-B0T4GsTIis2ZZykRnNOFfhyfW4qU/waXeP0BS5+G1IM=";
>    };
> 
>    postPatch = ''
>      sed -i '/tag_build = dev/d' setup.cfg
> +
> +    substituteInPlace pyproject.toml \
> +      --replace-fail "setuptools>=61.0,<69.3" "setuptools"

For the build-system? Not yet. #331315.
