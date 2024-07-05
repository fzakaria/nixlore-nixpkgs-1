From: "cfhammill" <cfhammill@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] python312Packages.cupy: 13.0->13.2, patch to find libcudart-static
Date: Fri, 05 Jul 2024 14:08:44 +0000
Message-ID: <324672.rc1666855293@nixpkgs.nixlore.dev>
In-Reply-To: <324672.rc1666066185@nixpkgs.nixlore.dev>
References: <324672@nixpkgs.nixlore.dev> <324672.rc1666066185@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/324672#discussion_r1666855293
X-GitHub-Login: cfhammill
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/cupy/default.nix b/pkgs/development/python-modules/cupy/default.nix
> @@ -41,16 +42,27 @@ let
> [...]
> -    inherit pname version;
> -    hash = "sha256-LwTnhX9pKnEzYNycOwZwmAarhAT8o5ta+XIcBKKXmq4=";
> +  src = fetchFromGitHub {
> +    owner = "cupy";
> +    repo = "cupy";
> +    rev = "v13.2.0";
> +    hash = "sha256-vZAtpIZztmsYeJeuq7yl7kgZse2azrIM3efHDmUswJI=";
> +    fetchSubmodules = true;

I think it's only the three in here: https://github.com/cupy/cupy/tree/main/third_party, these are required to build, and are vendored by the pypi release.
