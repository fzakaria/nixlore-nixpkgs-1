From: "MattSturgeon" <MattSturgeon@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] umu-launcher[-unwrapped]: init at 1.1.4
Date: Fri, 17 Jan 2025 11:29:44 +0000
Message-ID: <369259.rc1920058807@nixpkgs.nixlore.dev>
In-Reply-To: <369259.patch.4f4441e5cb04@nixpkgs.nixlore.dev>
References: <369259@nixpkgs.nixlore.dev> <369259.patch.4f4441e5cb04@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/369259#discussion_r1920058807
X-GitHub-Login: MattSturgeon
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/um/umu-launcher-unwrapped/package.nix b/pkgs/by-name/um/umu-launcher-unwrapped/package.nix
> @@ -0,0 +1,65 @@
> [...]
> +    makeFlagsArray+=(
> +      "PYTHON_INTERPRETER=${lib.getExe python3Packages.python}"
> +      "SHELL_INTERPRETER=${lib.getExe bash}"
> +      "PREFIX="
> +      "PYTHONDIR=/${python3Packages.python.sitePackages}"
> +      "DESTDIR=$out"
> +    )
> +  '';

I know we touched on this before, but my preference would be to set this via `makeFlags` instead of having a `preBuild` script.

I think this would make the package easier to override. Probably not a big deal, but it feels cleaner.

This could be done by _either_
- setting `DESTDIR` to some local path, then _later_ during the `installPhase` moving the files to `$out`,
- _or_ by setting `DESTDIR=${placeholder "out"}`.
