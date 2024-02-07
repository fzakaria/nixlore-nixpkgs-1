From: "ghost" <ghost@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python311Packages.qpsolvers: specify optional dependencies
Date: Wed, 07 Feb 2024 23:20:01 +0000
Message-ID: <287076.rc1482215392@nixpkgs.nixlore.dev>
In-Reply-To: <287076.patch.2b38c0de5236@nixpkgs.nixlore.dev>
References: <287076@nixpkgs.nixlore.dev> <287076.patch.2b38c0de5236@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/287076#discussion_r1482215392
X-GitHub-Login: ghost
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/qpsolvers/default.nix b/pkgs/development/python-modules/qpsolvers/default.nix
> @@ -27,19 +32,34 @@ buildPythonPackage rec {
> [...]
> +  };
> +
>    nativeCheckInputs = [
>      flit-core
> -    quadprog
>      unittestCheckHook
> -  ];
> +  ] ++ passthru.optional-dependencies.open_source_solvers;

nit: `flit-core` above should be part of `nativeBuildInputs` not CheckInputs
