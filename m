From: "Daholli" <Daholli@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] [24.11] pyfa: 2.60.2 -> 2.61.3
Date: Fri, 28 Feb 2025 01:15:40 +0000
Message-ID: <385471.rc1974588358@nixpkgs.nixlore.dev>
In-Reply-To: <385471.rc1974296940@nixpkgs.nixlore.dev>
References: <385471@nixpkgs.nixlore.dev> <385471.rc1974296940@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/385471#discussion_r1974588358
X-GitHub-Login: Daholli
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/py/pyfa/package.nix b/pkgs/by-name/py/pyfa/package.nix
> @@ -1,31 +1,124 @@
> [...]
> +  #
> +  # upstream does not include setup.py
> +  #
> +  patchPhase = ''
> +    cat > setup.py <<EOF
> +      from setuptools import setup
> +      setup(
> +        name = "${pname}",

I think while I generally agree we should do best practice a backport PR is probably not the best time to fix those issues. I think finalAttrs is currently not supported for python packages otherwise we would have gone with that
