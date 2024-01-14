From: "mweinelt" <mweinelt@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/6] nixos/parsedmarc: Fix build and runtime
Date: Sun, 14 Jan 2024 14:34:39 +0000
Message-ID: <280940.rc1451744964@nixpkgs.nixlore.dev>
In-Reply-To: <280940.patch.e82299570ee4@nixpkgs.nixlore.dev>
References: <280940@nixpkgs.nixlore.dev> <280940.patch.e82299570ee4@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/280940#discussion_r1451744964
X-GitHub-Login: mweinelt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/parsedmarc/default.nix b/pkgs/development/python-modules/parsedmarc/default.nix
> @@ -51,7 +51,8 @@ buildPythonPackage rec {
> 
>    postPatch = ''
>      substituteInPlace pyproject.toml \
> -      --replace "elasticsearch<7.14.0" "elasticsearch"
> +      --replace "elasticsearch<7.14.0" "elasticsearch" \
> +      --replace "elasticsearch-dsl==7.4.0" "elasticsearch-dsl"
>    '';

Use `pythonRelaxDepsHook` instead.

```nix
  nativeBuildInputs = [
    pythonRelaxDepsHook
  ];

  pythonRelaxDeps = [
    "elasticseearch"
    "elasticsearch-dsl"
  ];
