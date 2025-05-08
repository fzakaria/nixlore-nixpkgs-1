From: "pbsds" <pbsds@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Fixing `.override` interface stability
Date: Thu, 08 May 2025 07:50:17 +0000
Message-ID: <404946.c2862105900@nixpkgs.nixlore.dev>
In-Reply-To: <404946@nixpkgs.nixlore.dev>
References: <404946@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/404946#issuecomment-2862105900
X-GitHub-Login: pbsds
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Can you clarify your last example?
> [...]
> When would using `python3Packages.callPackage` like that be actually desirable? 
> [...]

This is a proposed migration for a pretty common pattern, which can be observed with

* [`rg python3Packages.callPackage pkgs/top-level/all-packages.nix`](https://gist.github.com/pbsds/620bf802b5e0befccf2445a5a0943294)
* [`rg python3Packages.buildPythonApplication pkgs/by-name/`](https://gist.github.com/pbsds/30cf0eae4dacedfff5ba67a1ed4b2fce)

User facing _applications_ may go in `pkgs` instead of `python3Package`, since they will never be `import`'ed by other python modules. Libraries on the other hand must go in `python3Packages` to be made available for every interpreter. 

This saves compute, not having to build every user-facing python application twice

EDIT:

> When would using `python3Packages.callPackage` like that be actually desirable? 

Rather than `by-name/fo/foo/package.nix` importing `python3Packages` as an argument, it would import separate names from `python3Packages` like `requests` and `typer`, which then becomes a part of the `.override` interface.
