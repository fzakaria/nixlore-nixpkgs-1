From: "SomeoneSerge" <SomeoneSerge@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python311Packages.ffcv: fix tests
Date: Tue, 25 Jun 2024 12:13:15 +0000
Message-ID: <322042.rc1652694137@nixpkgs.nixlore.dev>
In-Reply-To: <322042.patch.968cbb1fb658@nixpkgs.nixlore.dev>
References: <322042@nixpkgs.nixlore.dev> <322042.patch.968cbb1fb658@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/322042#discussion_r1652694137
X-GitHub-Login: SomeoneSerge
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/ffcv/default.nix b/pkgs/development/python-modules/ffcv/default.nix
> @@ -47,16 +56,58 @@ buildPythonPackage rec {
> [...]
> +  # modules and results in an import error. By changing the directory to
> +  # 'tests' the build directory is no long available and python will import
> +  # from the installed output in the nix store which does contain the C/C++
> +  # python modules.
> +  preCheck = ''
> +    cd tests
> +  '';
> +

```suggestion
  postCheck = ''
    cd ..
  '';
  
```
