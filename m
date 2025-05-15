From: "dotlambda" <dotlambda@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python3Packages.ploomber-extension: disable tests that fail on Darwin
Date: Thu, 15 May 2025 18:22:22 +0000
Message-ID: <407133.rc2091745353@nixpkgs.nixlore.dev>
In-Reply-To: <407133.patch.43a0e341d08a@nixpkgs.nixlore.dev>
References: <407133@nixpkgs.nixlore.dev> <407133.patch.43a0e341d08a@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/407133#discussion_r2091745353
X-GitHub-Login: dotlambda
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/ploomber-extension/default.nix b/pkgs/development/python-modules/ploomber-extension/default.nix
> @@ -40,12 +38,15 @@ buildPythonPackage rec {
>      pytest-jupyter
>    ];
>  
> +  # Tests fail on Darwin when sandboxed
> +  doCheck = !stdenv.isDarwin;

```suggestion
  doCheck = !stdenv.buildPlatform.isDarwin;
```
otherwise it will be changed by treewide PRs like https://github.com/NixOS/nixpkgs/pull/341407 or https://github.com/NixOS/nixpkgs/pull/386584
