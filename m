From: "jackyliu16" <jackyliu16@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] otb: init at 9.0.0
Date: Wed, 10 Jul 2024 05:05:56 +0000
Message-ID: <325630.rc1671621027@nixpkgs.nixlore.dev>
In-Reply-To: <325630.rc1669276297@nixpkgs.nixlore.dev>
References: <325630@nixpkgs.nixlore.dev> <325630.rc1669276297@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/325630#discussion_r1671621027
X-GitHub-Login: jackyliu16
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ot/otb/package.nix b/pkgs/by-name/ot/otb/package.nix
> @@ -0,0 +1,109 @@
> [...]
> +      libsvm
> +      libgeotiff
> +      muparser
> +      muparserx
> +      opencv
> +      perl
> +      python3
> +      python3.pkgs.numpy

@daspk04 To be honest, I'm not an expert on Python packaging.
What I say is base on searching of other existing packages. 
I searched carefully just now and **found that most of them actually use operations similar to yours** directly,
but `pkgs/by-name/op/openscad-unstable/package.nix` or `tools/text/gpt2tc/default.nix`, etc ... filter by `rg numpy $(rg -l mkDerivation)` provide a different soluition in basically the same situation as you, which use mkDerivation instead of buildPythonPackages or buildPythonApplication to packing python package and use python library.
