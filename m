From: "cameronraysmith" <cameronraysmith@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: DVC: No module named 'google.auth'
Date: Sat, 01 Mar 2025 16:24:52 +0000
Message-ID: <338146.c2692305480@nixpkgs.nixlore.dev>
In-Reply-To: <338146@nixpkgs.nixlore.dev>
References: <338146@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/338146#issuecomment-2692305480
X-GitHub-Login: cameronraysmith
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The same error still arises even if you manually override any possible combination of both the python dependencies and the buildInputs of the top-level dvc package (i.e. any case of buildInputs alone, dependencies alone, or both buildInputs and dependencies) that should be receiving the transitively propagated build inputs from both gcsfs and dvc-gs

```nix
  dvcPackage = pkgs.python312Packages.dvc;
  dvcWithGoogleAuth = (dvcPackage.overrideAttrs (oldAttrs: {
    buildInputs = oldAttrs.buildInputs ++ (with pkgs.python312Packages; [
      dvc-gs
      gcsfs
      dvc-objects
      aiohttp
      crcmod
      decorator
      fsspec
      google-auth
      google-auth-oauthlib
      google-cloud-storage
      requests
      ujson
    ]);
  })).overridePythonAttrs (oldAttrs: {
    dependencies = oldAttrs.dependencies ++ (with pkgs.python312Packages; [
      dvc-gs
      gcsfs
      dvc-objects
      aiohttp
      crcmod
      decorator
      fsspec
      google-auth
      google-auth-oauthlib
      google-cloud-storage
      requests
      ujson
    ]);
    pythonImportsCheck = [
      "dvc"
      "dvc.api"
      "dvc_gs"
      "google.auth"
    ];
  });
```

even though the additional python import checks for `dvc_gs` and `google.auth` pass during the build. That is to say the runtime error `ModuleNotFoundError: No module named 'google.auth'` still arises.

I note, in contrast to using via a flake-managed devShell above, that when installing dvc with `enableGoogle = true` via home-manager

```nix
  dvcWithOptionalRemotes = pkgs.dvc.override {
    enableGoogle = true;
  };
```

the program works as expected.
