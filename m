From: "ToasterUwU" <ToasterUwU@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] [24.11] pyfa: 2.60.2 -> 2.61.3
Date: Fri, 28 Feb 2025 02:41:16 +0000
Message-ID: <385471.rc1974674752@nixpkgs.nixlore.dev>
In-Reply-To: <385471.rc1974296940@nixpkgs.nixlore.dev>
References: <385471@nixpkgs.nixlore.dev> <385471.rc1974296940@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/385471#discussion_r1974674752
X-GitHub-Login: ToasterUwU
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

I agree, backport PRs are not the place to change this kind of stuff. 

Backports are purely meant for porting changes made on unstable back to stable and similar actions. 

On top of that, the creator of this PR didnt make this package, doesnt maintain it, said themselves that they arent well versed with git, so lets just not do this here and now.
