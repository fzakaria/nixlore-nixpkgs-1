From: "SomeoneSerge" <SomeoneSerge@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] cudaPackages: fix version solving (again)
Date: Sat, 20 Jan 2024 23:11:32 +0000
Message-ID: <282185.rc1460688654@nixpkgs.nixlore.dev>
In-Reply-To: <282185.patch.5cf0f04f95f7@nixpkgs.nixlore.dev>
References: <282185@nixpkgs.nixlore.dev> <282185.patch.5cf0f04f95f7@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/282185#discussion_r1460688654
X-GitHub-Login: SomeoneSerge
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/cuda-modules/generic-builders/multiplex.nix b/pkgs/development/cuda-modules/generic-builders/multiplex.nix
> @@ -77,14 +76,22 @@ let
> [...]
> +      (builtins.attrValues)
> +      (lists.flatten)
> +      (builtins.groupBy (p: lib.versions.majorMinor p.version))
> +      (builtins.mapAttrs (_: builtins.sort preferable))
> +      (builtins.mapAttrs (_: lib.take 1))
> +      (builtins.attrValues)
> +      (builtins.concatMap lib.trivial.id)
> +    ];

@ConnorBaker any comments on this stuff?
