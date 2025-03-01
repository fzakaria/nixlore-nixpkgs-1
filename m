From: "belamu" <belamu@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] nicegui: patch version in pyproject.toml
Date: Sat, 01 Mar 2025 20:45:48 +0000
Message-ID: <386199.rc1976488973@nixpkgs.nixlore.dev>
In-Reply-To: <386199.rc1976486365@nixpkgs.nixlore.dev>
References: <386199@nixpkgs.nixlore.dev> <386199.rc1976486365@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/386199#discussion_r1976488973
X-GitHub-Login: belamu
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/nicegui/default.nix b/pkgs/development/python-modules/nicegui/default.nix
> @@ -60,6 +60,15 @@ buildPythonPackage rec {
> [...]
>  
> +  # the version in the pyproject.toml file is always the version (+ "-dev")
> +  # before the version in the git tag
> +  # this is also fixed in the github publish workflow in the project itself
> +  postPatch = ''
> +    sed --in-place \
> +    's#^version = "[0-9]*\.[0-9]*\.[0-9]*-dev"$#version = "${version}"#' \
> +    pyproject.toml

I wanted to do it but then my editor removed the spaces....
Thanks.
