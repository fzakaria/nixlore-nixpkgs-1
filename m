From: "leonm1" <leonm1@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] python3.pkgs.home-assistant-chip-*: build from source
Date: Wed, 16 Oct 2024 19:27:37 +0000
Message-ID: <348149.rc1803680415@nixpkgs.nixlore.dev>
In-Reply-To: <348149.patch.28706f247930@nixpkgs.nixlore.dev>
References: <348149@nixpkgs.nixlore.dev> <348149.patch.28706f247930@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/348149#discussion_r1803680415
X-GitHub-Login: leonm1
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

We're going to have to keep this list up-to-date, right? I'm not very familiar with nixpkgs python. Is it possible to generate this list with something like `pip2nix` to make updates easy?
