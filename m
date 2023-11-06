From: "ghost" <ghost@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] qutebrowser: cleanup
Date: Mon, 06 Nov 2023 01:14:22 +0000
Message-ID: <265757.rc1382699242@nixpkgs.nixlore.dev>
In-Reply-To: <265757.patch.2c6991d11948@nixpkgs.nixlore.dev>
References: <265757@nixpkgs.nixlore.dev> <265757.patch.2c6991d11948@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/265757#discussion_r1382699242
X-GitHub-Login: ghost
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/networking/browsers/qutebrowser/default.nix b/pkgs/applications/networking/browsers/qutebrowser/default.nix
> @@ -86,7 +83,7 @@ python3.pkgs.buildPythonApplication {
>      runHook preInstall
>  
>      make -f misc/Makefile \
> -      PYTHON=${buildPackages.python3}/bin/python3 \
> +      PYTHON=${python3.pythonForBuild.interpreter} \

`pkgsForBuild` is wrong here, because we really want python from `pkgs/*On*/Build/*For*/Host`.

Your suggested change works only because, confusingly,

```
python.pythonForBuild != pkgs/*For*/Build.python
```

... there's a mistake *in the opposite direction* in pythons' `passthrufuns.txt` (with a `TODO` saying to correct it!) that undoes the error:

https://github.com/NixOS/nixpkgs/blob/eecc84500f0dc82f3b8b852a55dff494578766a2/pkgs/development/interpreters/python/passthrufun.nix#L92-L94

Let's not rely on this please.

So I suggest:

```suggestion
      PYTHON=${python3.pythonOnBuildForHost.interpreter} \
```

~which may require cherry-picking 563a66dc314ec75fe2c936f80d83005899b0ed9c from https://github.com/NixOS/nixpkgs/pull/265570.~ (it is merged)

Let's not perpetuate the mistake in `passthrufuns.txt`...
