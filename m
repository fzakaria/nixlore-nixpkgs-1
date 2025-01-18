From: "nullcubee" <nullcubee@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] umu-launcher[-unwrapped]: init at 1.1.4
Date: Sat, 18 Jan 2025 19:09:17 +0000
Message-ID: <369259.rc1921135490@nixpkgs.nixlore.dev>
In-Reply-To: <369259.rc1920058807@nixpkgs.nixlore.dev>
References: <369259@nixpkgs.nixlore.dev> <369259.rc1920058807@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/369259#discussion_r1921135490
X-GitHub-Login: nullcubee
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

Also going to third this, it’s not really that it *can’t* be done with the regular overrides but using the actual nix object makes it a lot easier to do those overrides which I think is a good thing in general. I mean, why do we use nix in the first place after all?
