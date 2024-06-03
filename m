From: "drupol" <drupol@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python311Packages.graph-tool: 2.65 -> 2.68
Date: Mon, 03 Jun 2024 12:26:51 +0000
Message-ID: <316424.rc1624367683@nixpkgs.nixlore.dev>
In-Reply-To: <316424.rc1623641939@nixpkgs.nixlore.dev>
References: <316424@nixpkgs.nixlore.dev> <316424.rc1623641939@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/316424#discussion_r1624367683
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

My suggestion is not about formatting but rather addressing the frequent misuse of `lib.optional` in `nixpkgs` PRs. For newcomers, using `lib.optional` can be more problematic since it implicitly wraps the value, whereas `lib.optionals` does so explicitly.

A way too common issue in `nixpkgs` is values being wrapped twice because many people do not understand the differences between these two functions.

Therefore, I often recommend using `lib.optionals`, especially in your case since the attribute you're updating is `dependencies`, which is a list. Following the same syntax pattern by using `lib.optionals` and adding the appropriate brackets is definitely better.
