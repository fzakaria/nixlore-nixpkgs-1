From: "symphorien" <symphorien@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] python3.pkgs.home-assistant-chip-*: build from source
Date: Sat, 19 Oct 2024 20:12:24 +0000
Message-ID: <348149.rc1807470443@nixpkgs.nixlore.dev>
In-Reply-To: <348149.rc1803680415@nixpkgs.nixlore.dev>
References: <348149@nixpkgs.nixlore.dev> <348149.rc1803680415@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/348149#discussion_r1807470443
X-GitHub-Login: symphorien
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/home-assistant-chip-wheels/default.nix b/pkgs/development/python-modules/home-assistant-chip-wheels/default.nix
> @@ -0,0 +1,305 @@
> [...]
> +  # So that would be easy, but we also need wheels for transitive dependencies.
> +  # the function saturateDependencies below computes this transitive closure.
> +  #
> +  # yes this list of dependencies contains both build tools and proper dependencies.
> +  env.PIP_NO_INDEX = "1";
> +  env.PIP_FIND_LINKS =
> +    let
> +      dependencies = [

the package is not in pypi and does not follow any convention to declare dependencies so I doubt that.
