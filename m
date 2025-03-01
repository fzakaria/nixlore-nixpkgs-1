From: "cameronraysmith" <cameronraysmith@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: DVC: No module named 'google.auth'
Date: Sat, 01 Mar 2025 06:16:06 +0000
Message-ID: <338146.c2692005194@nixpkgs.nixlore.dev>
In-Reply-To: <338146@nixpkgs.nixlore.dev>
References: <338146@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/338146#issuecomment-2692005194
X-GitHub-Login: cameronraysmith
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## Metadata

 - system: `"aarch64-darwin"`
 - host os: `Darwin 24.3.0, macOS 15.3`
 - multi-user?: `yes`
 - sandbox: `no`
 - version: `nix-env (Nix) 2.24.12`
 - nixpkgs: `/nix/store/kdynjy1mbgkdg4p196v9gx6ljpf7q4nk-source`

## Context

I get the same issue and it also occurs with `dvc pull`. Adding `google-auth`directly to the dvc `propagatedBuildInputs` via override with something like

```nix
  dvcWithOptionalRemotes = pkgs.dvc.override {
    enableGoogle = true;
  };

  dvcWithGoogleAuth = dvcWithOptionalRemotes.overrideAttrs (oldAttrs: {
    propagatedBuildInputs = oldAttrs.propagatedBuildInputs ++ [
      pkgs.python3Packages.google-auth
      pkgs.python3Packages.google-auth-oauthlib
    ];
  });
```

does not seem to resove it either.

Maybe one of the maintainers of dvc-gs ( @melling  ) 
https://github.com/NixOS/nixpkgs/blob/6e282518d2a7a44be706b67c176d31a655f88c7a/pkgs/development/python-modules/dvc-gs/default.nix#L45
or gcsfs ( @nbren12 ) 
https://github.com/NixOS/nixpkgs/blob/6e282518d2a7a44be706b67c176d31a655f88c7a/pkgs/development/python-modules/gcsfs/default.nix#L77
in addition to the dvc maintainers have some idea of how to fix it.

Perhaps
https://github.com/NixOS/nixpkgs/blob/6e282518d2a7a44be706b67c176d31a655f88c7a/pkgs/development/python-modules/dvc-gs/default.nix#L35-L38
needs to include `google.auth` (as a test) and there is an issue arising in association with
https://github.com/NixOS/nixpkgs/blob/6e282518d2a7a44be706b67c176d31a655f88c7a/pkgs/development/python-modules/dvc-gs/default.nix#L20-L21
