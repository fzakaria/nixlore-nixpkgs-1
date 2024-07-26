From: "ferrine" <ferrine@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python311Packages.dm-tree: fix darwin build
Date: Fri, 26 Jul 2024 07:26:27 +0000
Message-ID: <329946.rc1692628682@nixpkgs.nixlore.dev>
In-Reply-To: <329946.rc1692446409@nixpkgs.nixlore.dev>
References: <329946@nixpkgs.nixlore.dev> <329946.rc1692446409@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/329946#discussion_r1692628682
X-GitHub-Login: ferrine
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/dm-tree/default.nix b/pkgs/development/python-modules/dm-tree/default.nix
> @@ -24,7 +23,11 @@ buildPythonPackage rec {
>      hash = "sha256-VvSJTuEYjIz/4TTibSLkbg65YmcYqHImTHOomeorMJc=";
>    };
>  
> -  patches = [ ./cmake.patch ];
> +  patches = [
> +    ./0001-don-t-rebuild-abseil.patch
> +    ./0002-don-t-fetch-pybind11.patch
> +    ./0003-do-not-use-apple-if-in-cmake.patch

Done
