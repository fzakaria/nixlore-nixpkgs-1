From: "siphc" <siphc@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] [24.11] pyfa: 2.60.2 -> 2.61.3
Date: Fri, 28 Feb 2025 00:52:38 +0000
Message-ID: <385471.rc1974566194@nixpkgs.nixlore.dev>
In-Reply-To: <385471.rc1974296940@nixpkgs.nixlore.dev>
References: <385471@nixpkgs.nixlore.dev> <385471.rc1974296940@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/385471#discussion_r1974566194
X-GitHub-Login: siphc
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

It's showing me an error in another file when trying to build the package. I think `pname` is used somewhere else?
