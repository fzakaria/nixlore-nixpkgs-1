From: "mweinelt" <mweinelt@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/6] home-assistant: 2024.1.5 -> 2024.1.6
Date: Wed, 31 Jan 2024 01:37:40 +0000
Message-ID: <285124.rc1472202616@nixpkgs.nixlore.dev>
In-Reply-To: <285124.patch.d202100e9350@nixpkgs.nixlore.dev>
References: <285124@nixpkgs.nixlore.dev> <285124.patch.d202100e9350@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/285124#discussion_r1472202616
X-GitHub-Login: mweinelt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/servers/home-assistant/default.nix b/pkgs/servers/home-assistant/default.nix
> @@ -466,12 +484,13 @@ in python.pkgs.buildPythonApplication rec {
> [...]
> +    hash = "sha256-zCpdOl16ZkO9mr0nYZg1mlnGNaPaX0RALFEDRHGfKvM=";
>    };
>  
>    # Secondary source is pypi sdist for translations
>    sdist = fetchPypi {
> -    inherit pname version;
> +    inherit pname;
> +    version = "2024.1.5"; # FIXME 2024.1.6 was not released on PyPI yet

https://github.com/home-assistant/core/actions/runs/7715908262
