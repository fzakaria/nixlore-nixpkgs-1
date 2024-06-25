From: "SomeoneSerge" <SomeoneSerge@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python311Packages.ffcv: fix tests
Date: Tue, 25 Jun 2024 12:10:52 +0000
Message-ID: <322042.rc1652690215@nixpkgs.nixlore.dev>
In-Reply-To: <322042.rc1651369790@nixpkgs.nixlore.dev>
References: <322042@nixpkgs.nixlore.dev> <322042.rc1651369790@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/322042#discussion_r1652690215
X-GitHub-Login: SomeoneSerge
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/ffcv/default.nix b/pkgs/development/python-modules/ffcv/default.nix
> @@ -49,14 +54,59 @@ buildPythonPackage rec {
> [...]
> +  # doCheck = false;
> +
> +  # C/C++ python modules are only in the installed output and not in the build
> +  # directory. Since tests are run from the build directory python prefers to
> +  # import the local module first which does not contain the C/C++ python
> +  # modules and results in an import error. By changing the directory to
> +  # 'tests' the build directory is no long available and python will import
> +  # from the store which does contain the C/C++ python modules.

I'd write something shorter like `# The (incomplete) ./ffcv conflicts with the installed ${sitePackages}/ffcv` but feel free to keep the elaborated comment
