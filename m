From: "paschoal" <paschoal@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] pyfa: 2.60.2 -> 2.61.0
Date: Mon, 02 Dec 2024 16:50:40 +0000
Message-ID: <356622.rc1866219852@nixpkgs.nixlore.dev>
In-Reply-To: <356622.rc1864920234@nixpkgs.nixlore.dev>
References: <356622@nixpkgs.nixlore.dev> <356622.rc1864920234@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/356622#discussion_r1866219852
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

thank you for the suggestions and the quick explanation.

altough still not clear to me personally on why this is a footgun/bad pratice considering the code we have. I would rather not implement changes that I don't see the value directly and avoid risk overengineering the solution.

I think for this PR, my intention is to keep it simple and focus just on the migration from appImage to python build, there already two patch releases out.

there are a few optimizations that we can tackle later on:
- improving the memory-hungry db_update and pyinstaller step.
- better wrapper for the GTK and the python runner.
- evaluate if the string interpolations warrant any changes.
