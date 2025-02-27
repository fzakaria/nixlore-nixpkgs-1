From: "dotlambda" <dotlambda@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python313Packages.guestfs: disable
Date: Thu, 27 Feb 2025 18:22:04 +0000
Message-ID: <385536.rc1974121496@nixpkgs.nixlore.dev>
In-Reply-To: <385536.patch.08ca524e46da@nixpkgs.nixlore.dev>
References: <385536@nixpkgs.nixlore.dev> <385536.patch.08ca524e46da@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/385536#discussion_r1974121496
X-GitHub-Login: dotlambda
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/guestfs/default.nix b/pkgs/development/python-modules/guestfs/default.nix
> @@ -11,6 +12,9 @@ buildPythonPackage rec {
>    version = "1.40.1";
>    format = "setuptools";
>  
> +  # undefined symbol: PyEval_CallObject

I get
```
actions-0.c: In function ‘guestfs_int_py_acl_delete_def_file’:
actions-0.c:54:7: error: implicit declaration of function ‘PyEval_ThreadsInitialized’ [8;;https://gcc.gnu.org/onlinedocs/gcc-14.2.0/gcc/Warning-Options.html#index-Wimplicit-function-declaration-Wimplicit-function-declaration8;;]
   54 |   if (PyEval_ThreadsInitialized ())
      |       ^~~~~~~~~~~~~~~~~~~~~~~~~
```
and don't see `PyEval_CallObject`. Is that non-deterministic?
