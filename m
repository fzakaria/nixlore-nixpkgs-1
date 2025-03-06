From: "vcunat" <vcunat@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python313Packages.eventlet: use libredirect.hook
Date: Thu, 06 Mar 2025 06:25:21 +0000
Message-ID: <385610.rc1982760744@nixpkgs.nixlore.dev>
In-Reply-To: <385610.patch.903c34a9ea4a@nixpkgs.nixlore.dev>
References: <385610@nixpkgs.nixlore.dev> <385610.patch.903c34a9ea4a@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/385610#discussion_r1982760744
X-GitHub-Login: vcunat
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/eventlet/default.nix b/pkgs/development/python-modules/eventlet/default.nix
> @@ -43,16 +43,17 @@ buildPythonPackage rec {
> [...]
> +    libredirect.hook
> +    pytestCheckHook
> +  ];
>  
> -  # libredirect is not available on darwin
>    # tests hang on pypy indefinitely
> -  doCheck = !stdenv.hostPlatform.isDarwin && !isPyPy;
> +  doCheck = !isPyPy;

Have you tested this on darwin?  It's broken now on Hydra:
https://hydra.nixos.org/build/291685189
https://hydra.nixos.org/build/291685193#tabs-buildsteps
