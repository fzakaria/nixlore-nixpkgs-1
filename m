From: "vancluever" <vancluever@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python311Packages.keyutils: fix build
Date: Thu, 26 Oct 2023 16:29:35 +0000
Message-ID: <263500.rc1373442175@nixpkgs.nixlore.dev>
In-Reply-To: <263500.rc1373416893@nixpkgs.nixlore.dev>
References: <263500@nixpkgs.nixlore.dev> <263500.rc1373416893@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/263500#discussion_r1373442175
X-GitHub-Login: vancluever
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/keyutils/default.nix b/pkgs/development/python-modules/keyutils/default.nix
> @@ -16,7 +16,12 @@ buildPythonPackage rec {
>      substituteInPlace setup.py --replace '"pytest-runner"' ""
>    '';
>  
> +  postConfigure = ''
> +    ${cython}/bin/cython keyutils/_keyutils.pyx

Using the bare path fails:

```
❯ nix build .#python311Packages.keyutils
warning: Git tree '/home/chrism/src/nixpkgs' is dirty
error: builder for '/nix/store/5r6jhm1h9mkpbji4csip8bf5j99h77pg-python3.11-keyutils-0.6.drv' failed with exit code 127;
       last 10 log lines:
       > unpacking sources
       > unpacking source archive /nix/store/dxc4n5ln8sm8rm6hpkjxgzfd3c6fi0wz-source
       > source root is source
       > setting SOURCE_DATE_EPOCH to timestamp 315619200 of file source/tox.ini
       > patching sources
       > updateAutotoolsGnuConfigScriptsPhase
       > configuring
       > no configure script, doing nothing
       > /nix/store/j4w7yj8c4z7zg5y6bhhypnl456dwmrc5-stdenv-linux/setup: line 127: cython: command not found
       > /nix/store/j4w7yj8c4z7zg5y6bhhypnl456dwmrc5-stdenv-linux/setup: line 144: pop_var_context: head of shell_variables not a function context
       For full logs, run 'nix log /nix/store/5r6jhm1h9mkpbji4csip8bf5j99h77pg-python3.11-keyutils-0.6.drv'.
```

I'm updating to use `getExe'`.
