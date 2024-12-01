From: "paschoal" <paschoal@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] pyfa: 2.60.2 -> 2.61.0
Date: Sun, 01 Dec 2024 18:56:06 +0000
Message-ID: <356622.rc1864983482@nixpkgs.nixlore.dev>
In-Reply-To: <356622.rc1864920234@nixpkgs.nixlore.dev>
References: <356622@nixpkgs.nixlore.dev> <356622.rc1864920234@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/356622#discussion_r1864983482
X-GitHub-Login: paschoal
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

searching nixos/nixpkgs for $pname declaration without braces, I don't see any adoption of this practice;

maybe a good write up on it would help understanding the benefit and increasing the adoption of the pratice?
