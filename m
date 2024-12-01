From: "pluiedev" <pluiedev@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] pyfa: 2.60.2 -> 2.61.0
Date: Sun, 01 Dec 2024 20:02:29 +0000
Message-ID: <356622.rc1864999638@nixpkgs.nixlore.dev>
In-Reply-To: <356622.rc1864920234@nixpkgs.nixlore.dev>
References: <356622@nixpkgs.nixlore.dev> <356622.rc1864920234@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/356622#discussion_r1864999638
X-GitHub-Login: pluiedev
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/py/pyfa/package.nix b/pkgs/by-name/py/pyfa/package.nix
> @@ -1,31 +1,124 @@
> [...]
> +  # upstream does not include setup.py
> +  #
> +  patchPhase = ''
> +    cat > setup.py <<EOF
> +      from setuptools import setup
> +      setup(
> +        name = "${pname}",
> +        version = "${version}",

In Nix derivations, attributes are automatically passed to the builder script as Bash variables. You can try running echo $pname yourself and see that it exists and it is set to the current value of pname.

The main benefit of this theoretically is that when a package is overridden with overrideAttrs, the setup.py reacts to the override as it is synchronized with the overridden variables. Using string substitution will bake the values directly into the builder, meaning that an override won't change the generated setup.py.

*That said,* I'm not 100% certain that this will cause a rebuild when pname and version are overridden, unlike using other override-aware mechanisms like `finalAttrs`. Try if it works first
