From: "drupol" <drupol@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python311Packages.graph-tool: 2.65 -> 2.68
Date: Sun, 02 Jun 2024 19:47:36 +0000
Message-ID: <316424.rc1623641939@nixpkgs.nixlore.dev>
In-Reply-To: <316424.patch.ab6157cb934f@nixpkgs.nixlore.dev>
References: <316424@nixpkgs.nixlore.dev> <316424.patch.ab6157cb934f@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/316424#discussion_r1623641939
X-GitHub-Login: drupol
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

Non blocking comment

```suggestion
  ] ++ lib.optionals stdenv.isDarwin [
    llvmPackages.openmp
  ];
```
