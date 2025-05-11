From: "Sigmanificient" <Sigmanificient@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python3Packages.firedrake: init at 2025.4.0.post0
Date: Sun, 11 May 2025 21:42:34 +0000
Message-ID: <406239.rc2083627998@nixpkgs.nixlore.dev>
In-Reply-To: <406239.patch.04dd87a7b3e0@nixpkgs.nixlore.dev>
References: <406239@nixpkgs.nixlore.dev> <406239.patch.04dd87a7b3e0@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/406239#discussion_r2083627998
X-GitHub-Login: Sigmanificient
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/firedrake/default.nix b/pkgs/development/python-modules/firedrake/default.nix
> @@ -0,0 +1,180 @@
> [...]
> +      # These scripts are used by official source distribution only,
> +      # and do not make sense in our binary distribution.
> +      sed -i '/firedrake-\(check\|status\|run-split-tests\)/d' pyproject.toml
> +    ''
> +    + lib.optionalString stdenv.hostPlatform.isLinux ''
> +      substituteInPlace firedrake/petsc.py --replace-fail \
> +        'program = ["ldd"]' \
> +        'program = ["${lib.getBin glibc}/bin/ldd"]'

```suggestion
        'program = ["${lib.getExe' glibc "ldd"}"]'
```
You can directly retrieve a specific program out of a derivation, which had some basic failsafes
