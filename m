From: "mjoerg" <mjoerg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python311Packages.graph-tool: 2.65 -> 2.68
Date: Mon, 03 Jun 2024 12:19:52 +0000
Message-ID: <316424.rc1624336620@nixpkgs.nixlore.dev>
In-Reply-To: <316424.rc1623641939@nixpkgs.nixlore.dev>
References: <316424@nixpkgs.nixlore.dev> <316424.rc1623641939@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/316424#discussion_r1624336620
X-GitHub-Login: mjoerg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/graph-tool/default.nix b/pkgs/development/python-modules/graph-tool/default.nix
> @@ -64,13 +84,15 @@ buildPythonPackage rec {
>      pygobject3
>      scipy
>      sparsehash
> -  ];
> +  ] ++ lib.optional stdenv.isDarwin llvmPackages.openmp;

Thanks, I followed your suggestion but kept the formatting according to `nixfmt-rfc-style`.
I also switched from `stdenv.isDarwin` to `stdenv.cc.isClang`, which should be more appropriate.
