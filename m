From: "bengsparks" <bengsparks@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python3Packages.uv-build: init at 0.6.6
Date: Sun, 09 Mar 2025 22:34:23 +0000
Message-ID: <388519.rc1986437094@nixpkgs.nixlore.dev>
In-Reply-To: <388519.rc1986433041@nixpkgs.nixlore.dev>
References: <388519@nixpkgs.nixlore.dev> <388519.rc1986433041@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/388519#discussion_r1986437094
X-GitHub-Login: bengsparks
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/uv-build/default.nix b/pkgs/development/python-modules/uv-build/default.nix
> @@ -0,0 +1,37 @@
> [...]
> +  lib,
> +}:
> +
> +buildPythonPackage {
> +  pname = "uv-build";
> +  pyproject = true;
> +
> +  inherit (pkgs.uv)

Due to how `pkgs/top-level/python-packages.nix` works, changing this to `inherit (uv)`, and changing `pkgs` to `uv` in the import list, this will pull in the `python3Packages.uv` (`pkgs/development/python-modules/uv/default.nix`), not `pkgs.uv` (`pkgs/by-name/uv/uv/package.nix`).

You can test this by setting a different version in `python3Packages.uv`, e.g. `0.8`, and rebuilding the package.

Your output will begin with
```
$ nix-build -A python3Packages.uv-build
this derivation will be built:
  /nix/store/bfzw9jbb3jjca2m01x7ldbb2ya9cx492-python3.12-uv-build-0.8.drv
                                                                  ^^^
```

This means changes to `python3Packages.uv` will cause this module to be rebuilt, which is not necessary, as the `uv-build` crate in astrals' `uv` monorepo (which is pulled in by `pkgs.uv`) provides all we need already.
