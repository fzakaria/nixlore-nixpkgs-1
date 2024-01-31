From: "GaetanLepage" <GaetanLepage@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] ruff: 0.1.13 -> 0.1.15
Date: Wed, 31 Jan 2024 07:08:06 +0000
Message-ID: <282358.rc1472387453@nixpkgs.nixlore.dev>
In-Reply-To: <282358.rc1472124366@nixpkgs.nixlore.dev>
References: <282358@nixpkgs.nixlore.dev> <282358.rc1472124366@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/282358#discussion_r1472387453
X-GitHub-Login: GaetanLepage
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/pydantic-settings/default.nix b/pkgs/development/python-modules/pydantic-settings/default.nix
> @@ -50,11 +50,21 @@ buildPythonPackage rec {
>      export HOME=$TMPDIR
>    '';
>  
> +  # We separate the tests from the package so that it does not depend on ruff.
> +  # We do not want all of the downstream packages that depend on pydantic-settings to also depend on ruff.

You are right. It should be better now. If you want to further change it, please tell me.
