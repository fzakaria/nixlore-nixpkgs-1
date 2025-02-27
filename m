From: "9999years" <9999years@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] [24.11] pyfa: 2.60.2 -> 2.61.3
Date: Thu, 27 Feb 2025 20:29:58 +0000
Message-ID: <385471.rc1974296940@nixpkgs.nixlore.dev>
In-Reply-To: <385471.patch.89f462e665d4@nixpkgs.nixlore.dev>
References: <385471@nixpkgs.nixlore.dev> <385471.patch.89f462e665d4@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/385471#discussion_r1974296940
X-GitHub-Login: 9999years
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

Non-blocking: If you inline `pname` here, you can remove the `rec` keyword. (`rec` can lead to confusing errors so IIRC we try to avoid it, although I don't see this documented anywhere...)
