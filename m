From: "ruro" <ruro@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Fixing `.override` interface stability
Date: Wed, 07 May 2025 15:52:50 +0000
Message-ID: <404946.c2859135461@nixpkgs.nixlore.dev>
In-Reply-To: <404946@nixpkgs.nixlore.dev>
References: <404946@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/404946#issuecomment-2859135461
X-GitHub-Login: ruro
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Can you clarify your last example?

> ```nix
> # pkgs/by-name/ba/bar/override.nix:
> { python3Packages }:
> package: # if we never use/force `package` there should be no issues with its arguments not matching `pkgs`
> python3Packages.callPackage ./package.nix { };
> ```

When would using `python3Packages.callPackage` like that be actually desirable? I might be misunderstanding something, but wouldn't this make `bar` only available for the latest version of python, with no way for the user to `override` the `python3Packages` itself with a different version.

Wouldn't it almost always be preferable to use `/pkgs/top-level/python-packages.nix`? Or is this `override.nix` proposal intended to also slowly replace `top-level/python-packages.nix` like `by-name` is replacing `all-packages.nix`?
