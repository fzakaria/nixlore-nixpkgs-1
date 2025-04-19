From: "doronbehar" <doronbehar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python312Packages.mpi4py: convert dependency mpi to python module
Date: Sat, 19 Apr 2025 17:12:21 +0000
Message-ID: <399291.rc2051531793@nixpkgs.nixlore.dev>
In-Reply-To: <399291.patch.3f2710502ee9@nixpkgs.nixlore.dev>
References: <399291@nixpkgs.nixlore.dev> <399291.patch.3f2710502ee9@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/399291#discussion_r2051531793
X-GitHub-Login: doronbehar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/mpi4py/default.nix b/pkgs/development/python-modules/mpi4py/default.nix
> @@ -31,7 +32,7 @@ buildPythonPackage rec {
>    ];
>  
>    dependencies = [
> -    mpi
> +    (toPythonModule mpi)

```suggestion
    # Use toPythonModule so that also the mpi executables will be propagated to
    # generated Python environment.
    (toPythonModule mpi)
```
