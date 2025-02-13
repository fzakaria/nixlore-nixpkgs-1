From: "GaetanLepage" <GaetanLepage@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] pykickstart: init at 3.62
Date: Thu, 13 Feb 2025 09:37:15 +0000
Message-ID: <381653.c2656028670@nixpkgs.nixlore.dev>
In-Reply-To: <381653@nixpkgs.nixlore.dev>
References: <381653@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/381653#issuecomment-2656028670
X-GitHub-Login: GaetanLepage
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> It's a module/library and an application with binaries with CLI interaction. There are other packages which are not included in nixpkgs which use `pykickstart` as a library but those have their own RPM/Fedora-specific dependencies because of which, they cannot be included in nixpkgs. Therefore, this source can only be consumed as a CLI application, not a module/library.

Ok, in this case the `pkgs/by-name`/top-level approach is fine.
Otherwise, just know that you can achieve both. You properly define the package under `pythonPackages` (i.e. the derivation is in `pkgs/development/python-modules/foo/default.nix`.
And then you add a `pkgs/by-name/fo/foo/package.nix` containing:
```nix
{ python3Packages }: with python3Packages; toPythonApplication foo
```
