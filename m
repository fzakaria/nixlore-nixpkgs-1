From: "doronbehar" <doronbehar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python3Packages.mpi4py: skip spawn related tests
Date: Sun, 06 Jul 2025 07:57:56 +0000
Message-ID: <422871.rc2188091442@nixpkgs.nixlore.dev>
In-Reply-To: <422871.patch.b80fccf9acd5@nixpkgs.nixlore.dev>
References: <422871@nixpkgs.nixlore.dev> <422871.patch.b80fccf9acd5@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/422871#discussion_r2188091442
X-GitHub-Login: doronbehar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/mpi4py/default.nix b/pkgs/development/python-modules/mpi4py/default.nix
> @@ -56,6 +56,7 @@ buildPythonPackage rec {
>  
>    passthru = {
>      inherit mpi;
> +    tests.mpich = mpi4py.override { mpi = mpich; };

If you wish every commit to be evaluated without errors, then you need to add in this 1st commit the `mpi4py` and `mpich` arguments to the package arguments. Also, I'd suggest using this formatting:

```suggestion
    tests = {
      mpich = ...;
    };
  };
```
